From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unfirewalled Elixir services potentially vulnerable to RCE due to surprising shell scripts
Date: Thu, 15 Jul 2021 02:40:45 +0000
Message-ID: <130244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130244
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect to have found a potentially security issue with Elixir based services that run on NixOS with `networking.firewall.enable = false`. The firewall is on by default, so the impact may be low. I also have only superficial understanding of Elixir and Erlang, so I'd like others to check if the below is true. 

### Background

Elixir runs on the Erlang VM. Erlang was made for distributed computing, so it will listen by default on all network interfaces for messages between Erlang nodes control messasges. These messages are capable remote code execution; they need to be protected by a password ("cookie") as described on https://erlang.org/doc/reference_manual/distributed.html#security.

(The fact that it listens on all interfaces is a bad default for security; users of multi-node Erlang should configure it explicitly and configure security accordingly. NixOS sets the default to `localhost` for most other networked services, see https://github.com/NixOS/nixpkgs/issues/100192#issuecomment-706633913.) 

The Elixir `Mix` build tool is used (generally, and in NixOS) to build Elixir software. It has a function to generate a random `COOKIE` (https://hexdocs.pm/mix/Mix.Tasks.Release.html#module-options):

> `:cookie` - a string representing the Erlang Distribution cookie. If this option is not set, a random cookie is written to the `releases/COOKIE` file when the first release is assembled.

`releases/COOKIE` does not exist because nix builds delete it, as publicly known, reproducibly generated passwords are ineffective:

https://github.com/NixOS/nixpkgs/blob/fe653f953d3a1f09ef6888f0ecc3490b2f2a0216/pkgs/development/beam-modules/mix-release.nix#L94-L100

### Problem

Now to the issue.

The `Mix` build tool generates startup shell scripts for built Elixir programs, which read the `releases/COOKIE` file. If it does not exist, the startup shell script is supposed to fail with an error, in [code](https://github.com/elixir-lang/elixir/blob/799b4ceb8b674da91ff5b51699450aa295fb720b/lib/mix/lib/mix/tasks/release.init.ex#L85-L100):

```sh
set -e
# ...
export RELEASE_COOKIE="${RELEASE_COOKIE:-"$(cat "$RELEASE_ROOT/releases/COOKIE")"}"
```

The `set -e` is intended to make the script fail if the file cannot be read.

Now, the problem is that 99% of shell scripts are broken. Even regular shell users do not generally understand shell, because the language has myriad of exceptions, and poor defaults (fail-silently, keep-going-past-critical-errors).

`set -e` is ineffective here because of the [9th exception of when `set -e` does not work as expected](http://mywiki.wooledge.org/BashFAQ/105):

The `export` keyword disables it, swallowing the exit code of the subshell.

The code

```sh
set -e
RELEASE_COOKIE="${RELEASE_COOKIE:-"$(cat "$RELEASE_ROOT/releases/COOKIE")"}"
export RELEASE_COOKIE
```

would have worked, but alas, doing `export MYVAR`, as around 99% of shell users write, is wrong for the intended semantics.

As a result, `cat .../COOKIE` will fail as the file does not exist, the `$(...)` shell substitution will produce the empty string, the shell script will continue past the intended-to-be-fatal error, and thus `RELEASE_COOKIE` will be the empty string.

**The password to the Erlang inter-node remote code execution will be the empty string.**

If the machine is not firewalled, this is bad.


## Tasks

* [ ] Check if the above is accurate.
* [x] Report this issue to Mix upstream, so that the shell script gets ~replaced by a not-silently-failing, safer, easier-to-learn language with sane defaults like Python~ fixed until the next critical bug surfaces arises.
  * I have already done this prior to filing this issue and a fix was committed: https://github.com/elixir-lang/elixir/issues/11114
* [ ] Change all Elixir services to listen to `localhost` by default, like [other NixOS services](https://github.com/NixOS/nixpkgs/issues/100192#issuecomment-706633913), adding options to set the listen interface.
  * [ ] PR to improve plausible, and Elixir service, at #130297

---

CC @happysalada @dlesl @LnL7 from nixpkgs Elixir history.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130244
