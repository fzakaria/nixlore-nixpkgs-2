From: "jdeitmerg" <jdeitmerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Sat, 15 Nov 2025 04:55:46 +0000
Message-ID: <160289.c3535964580@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-3535964580
X-GitHub-Login: jdeitmerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happened to me as well. No rebooting or daemon-killing would help. This went on for multiple days.

## Fix

Not sure what fixed it, possibly the automatic system upgrade that ran yesterday. 🤔 

## Collected information

```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.812778.3acb677ea67d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/7gqdrfgabgxvibhdc0lrznlxqcpsb1yx-nixos-25.05/nixos`
```

I possibly suspended the PC while `nixos-rebuild` was running. Also I had to perform a hard poweroff once after resume from suspend didn't work. Not sure whether `nixos-rebuild` was running then, too.

The only interesting hint I saw in the stuck state was one of the last lines in the `strace` of `nix-daemon`. If I remember correctly this was while running `nix-shell -p ...`:

```
flock(17, LOCK_EX|LOCK_NB) = -1 EAGAIN (Resource temporarily unavailable)
```

It was on the file `/nix/store/y28c83zz73yr4vwz1fsl4nsrn6yz5fj0-gcc-14.3.0.lock`

## Going forward

I disabled automatic system upgrades because I'm worried I might suspend (or even hard poweroff) during an update.

My `strace`ing wasn't reliable. I ran it like this:

```
# ps aux | grep nix-daemon
root        2317  0.0  0.4 459408 31728 ?        Ssl  05:02   0:00 nix-daemon --daemon
root       16015  0.0  0.0   7172  2844 pts/2    S+   05:47   0:00 grep nix-daemon

# strace -f -p 2317
```

But that didn't always produce outputs during `nixos-rebuild`.

Can anyone suggest a way to reliably attach to the process that does the actual heavy-lifting of `nixos-rebuild`?
