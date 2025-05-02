From: "ScoreUnder" <ScoreUnder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .xprofile is being sourced twice
Date: Fri, 02 May 2025 00:09:37 +0000
Message-ID: <119513.c2846037310@nixpkgs.nixlore.dev>
In-Reply-To: <119513@nixpkgs.nixlore.dev>
References: <119513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119513#issuecomment-2846037310
X-GitHub-Login: ScoreUnder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also experiencing this!

Initial investigation
I decided I'd debug it by putting this at the top of my xprofile:
```sh
exec 44>>/tmp/startup_from_profile.log
BASH_XTRACEFD=44
set -x
printf "%s\n" "${BASH_SOURCE[@]}" "$0" >&44
```
The first 3 lines there are to write all the commands to a logfile at `/tmp/startup_from_profile.log`, and then the theory is I can search it for the second occurrence of my xprofile commands and then scroll up a bit to see what it was doing immediately beforehand.

As it turns out, there's not that much there at all, but there is something!
```sh
[... snip commands from my .xprofile ...]
+ '[' -z '' ']'
+ export _DID_SYSTEMD_CAT=1
+ _DID_SYSTEMD_CAT=1
+ exec /nix/store/b2cfj7yk3wfg1jdwjzim7306hvsc5gnl-systemd-257.3/bin/systemd-cat -t xsession /nix/store/d08x6v3x9wm1r2a3mndr4rws7jrdzyrj-xsession-wrapper /nix/store/xlb3m82xz0qkc29vwy5cryz79pmzi5pl-xsession
++ printf '%s\n' /home/score/.xprofile /nix/store/d08x6v3x9wm1r2a3mndr4rws7jrdzyrj-xsession-wrapper /nix/store/d08x6v3x9wm1r2a3mndr4rws7jrdzyrj-xsession-wrapper
[... snip commands from my .xprofile ...]
```
So it looks like right after the first `.xprofile` ends, it checks and sets an env var (`_DID_SYSTEMD_CAT`) and then execs into... something, at which point we lose our xtrace until the next time `.xprofile` executes. That something is `systemd-cat`, which looks to be very approximately the same thing as piping the command into `logger`, so the actual part we care about is the inner command: `/nix/store/d08x6v3x9wm1r2a3mndr4rws7jrdzyrj-xsession-wrapper /nix/store/xlb3m82xz0qkc29vwy5cryz79pmzi5pl-xsession`

The `xsession-wrapper` script in question starts like this:
```sh
#! /nix/store/cvlbhhrvzfkjl2hrrzhq3vr5gzan1r60-bash-interactive-5.2p37/bin/bash

# Shared environment setup for graphical sessions.

. /etc/profile
if test -f ~/.profile; then
    source ~/.profile
fi

cd "$HOME"

# Allow the user to execute commands at the beginning of the X session.
if test -f ~/.xprofile; then
    source ~/.xprofile
fi

if [ -z "$_DID_SYSTEMD_CAT" ]; then
  export _DID_SYSTEMD_CAT=1
  exec /nix/store/b2cfj7yk3wfg1jdwjzim7306hvsc5gnl-systemd-257.3/bin/systemd-cat -t xsession "$0" "$@"
fi
```
(Followed by some more code).

Diagnosis
To me this looks like a pretty simple case: the `_DID_SYSTEMD_CAT` variable is used to stop infinite recursion (though I can't explain why it's unset so much later down the script...) while it re-executes with a wrapper. This kind of construct is normally at the very top of a script, and the associated `unset` also immediately follows it.

The relevant part of the script in code:
https://github.com/NixOS/nixpkgs/blob/4aade04ec6e41ed8da13f39f5cb3b9aed8fd0ce0/nixos/modules/services/x11/display-managers/default.nix#L65-L121

Context digging
The person who originally wrote that piece of wrapper code probably knew what they were doing, and maybe it's evolved over time and people unaware of the meaning of it have added to the beginning of the script without realising the consequences of that.

So it's time to break out the git blame: https://github.com/NixOS/nixpkgs/blame/4aade04ec6e41ed8da13f39f5cb3b9aed8fd0ce0/nixos/modules/services/x11/display-managers/default.nix#L65-L121

The code to relaunch with systemd-cat has been in there for 6 years, but the current position of the `.profile` and `.xprofile` sourcing has been shuffled around 3-4 years ago, which is indeed more recent.

The one from 3 years ago seems to have simply been following suit with what was already there, where positioning is concerned: https://github.com/NixOS/nixpkgs/commit/881512e23f51f0c00f5adb58788998aca65ebea3

The older one from 4 years ago seems to intend to move this block high up enough to allow it to influence other actions in the profile, but it erroneously also moved it above the reexec-with-wrapper: https://github.com/NixOS/nixpkgs/commit/37460768e229cbaf388b1523b17379b7d397a2f8
...but there was precedent! There's code above it still!

So I'll blame off that commit and investigate further: https://github.com/NixOS/nixpkgs/blame/37460768e229cbaf388b1523b17379b7d397a2f8/nixos/modules/services/x11/display-managers/default.nix#L33-L79

It looks from this like the wrapper block was added in 8 years ago, while the .profile stuff above it was added 13 years ago -- so I wonder why it wasn't added at the top? I'm going to dig in a little further.

- go to "fix X.org session script logging" commit https://github.com/NixOS/nixpkgs/commit/13bb5ff4027bb148754fd1cfdf2a5653d7f77101
    - it seems to have moved the block down intentionally, did it cause problems before?
    - appears to be part of PR https://github.com/NixOS/nixpkgs/pull/29401
    - which fixes bug https://github.com/NixOS/nixpkgs/issues/29106
    - the actual bug itself isn't related to the position of the code block in the shell script, it was a condition in the nix code being partly backwards.
    - i looked at the pull request and someone mentioned that moving the block fixed their issue with trying to redirect them both: <https://github.com/NixOS/nixpkgs/pull/29401#issuecomment-347016927>. i don't know exactly what issue the user was having, but looking at the diff here and the code more closely, it looks like the dbus wrapper relaunch thing may have made the redirections both run twice. so before this change we'd have something like this happen:
        - script is running with default stdout/stderr
        - it reexecutes with `systemd-cat`
        - now: stdout → journal; stderr → journal.
        - it starts up `tee` to split output between `.xsession-errors` and stdout (the journal), then points its stdout there (notably not its stderr!)
        - now: stdout → `tee .xsession-errors` → journal; stderr → journal
        - it reexecutes with dbus-launch
        - it doesn't reexec with systemd-cat this time because the environment variable hasn't been cleared
        - so we're still at: stdout → `tee .xsession-errors` → journal; stderr → journal
        - it runs /etc/profile, which could conceivably output some stuff to stdout
            - this is important! this advances the stream position in the `tee` process, and it's writing rather than appending so there is no automatic reset-to-end-of-file behaviour
            - let's say it gets "Hi!\n", which is 4 characters long, so now it'll have its seek position at 4
            - i will represent this as `tee .xsession-errors@4`
        - it executes another `tee` instance, which opens the file for writing with seek position 0 and truncates the file to 0 bytes
        - now: stdout → `tee .xsession-errors@0` → `tee .xsession-errors@4` → journal; stderr → journal
        - everything continue as normal from there, but the `tee` processes will have their seek positions desynced if any output occurred before the second one started. (which is the case i'm exploring here)
        - some time later on, a descendant of the xprofile decides to pipe up; something outputs "hello world\n" to stdout
        - stdout -"hello world\n"→ `tee .xsession-errors@0` → `tee .xsession-errors@4` → journal
        - the newer tee sees it, writes "hello world\n" at position 0, so our log says "hello world\n"
        - stdout → `tee .xsession-errors@12` -"hello world\n"→ `tee .xsession-errors@4` → journal
        - then the older tee sees it and writes "hello world\n" at position 4, so our log says "hellhello world\n"
        - stdout → `tee .xsession-errors (@ 12)` → `tee .xsession-errors@16` -"hello world\n"→ journal
        - (the journal gets "hello world\n" as it should)
        - then let's say something decides to output "is it working?\n"
        - stdout -"is it working?\n"→ `tee .xsession-errors@12` → `tee .xsession-errors@16` → journal
        - the newer tee (with seek position == len("hello world\n") == 12) writes "is it working?\n" at position 12, so our log says "hellhello wois it working?\n"
        - stdout → `tee .xsession-errors@27` -"is it working?\n"→ `tee .xsession-errors@16` → journal
        - the older tee (with seek position == len("Hi!\n") + len("hello world\n") == 16) does the same at position 16, so our log says "hellhello wois iis it working?\n"
        - stdout → `tee .xsession-errors@27` → `tee .xsession-errors@31` -"is it working?\n"→ journal
        - (the journal gets "is it working?\n" as it should)
        - and so on, the log keeps getting mangled. I don't know what the original user in the bug was experiencing exactly, as that's lost in a chat log somewhere, but this seems like a pretty likely issue.
    - the pull request fixed this by moving the redirects after the dbus launch, so that the script gets restarted by dbus-launch before the first tee happens, so it doesn't happen twice.

this has pretty much confirmed to me that the reexec-with-wrapper code was intended to be executed early on, but unfortunately in order to fix some hard-to-debug issues with redirection it was moved lower down later in its life.

i think i can come up with a better solution...

Proposed solution
~~implement call-with-continuation as an extension to bash and use that instead of raw re-execution~~ ok that was a joke please laugh, but also what if it isn't???

extended joke
```bash
continue_from=${1#--cc-continue-from=}
if [ "$continue_from" = "$1" ]; then continue_from=0
else shift
fi
continue_arg=--cc-continue-from=$((continue_from+1))

case $continue_from in
    0) exec systemd-cat -t xsession -- "$0" "$continue_arg" "$@";;
    1)
        exec &> >(tee ~/.xsession-errors)
        [ -z "$DBUS_SESSION_BUS_ADDRESS" ] && exec dbus-launch --exit-with-session "$0" "$continue_arg" "$sessionType" "$@"
        ;;
    2)
        # ... etc
        exit 0
        ;;
    *) exit 1;;
esac
exec "$0" "$continue_arg" "$@"
```
yea that's in desperate need of some syntax sugar

thankfully we don't have to deal with the script being re-executed by dbus-launch now apparently, so we only have the one re-exec to take care of

i think the solution will be fairly simple:

1. move the redirects up to the top of the script again (before literally anything else), with the re-execution coming first
2. optionally bring that `unset` back close to its friend so we don't leave the environment polluted for all descendants of `.xprofile`
3. optionally optionally, split the "log to file" case out from the "log to file and journal" case, because if we're only logging to a file then we don't need to launch a `tee` process and we can be a lot more lightweight about it.
3. probably less optionally, stick a comment on the reexec bit saying "this restarts the whole script, meaning it redoes everything before this point again, so it has to come first"

i might have a go at PRing this, but also i have a lot on my plate irl and a bad habit of never getting around to things like this. i'll put it on my todo list though
