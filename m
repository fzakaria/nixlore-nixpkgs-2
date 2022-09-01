From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell runs old version
Date: Thu, 01 Sep 2022 08:02:09 +0000
Message-ID: <189221.c1233898053@nixpkgs.nixlore.dev>
In-Reply-To: <189221@nixpkgs.nixlore.dev>
References: <189221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189221#issuecomment-1233898053
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @06kellyjac could you change your nixpkgs maintainer name to the github user name to prevent such confusion?

that's not a requirement of the nixpkgs maintainer list and I'm far from the only one. I kindly ask that you check the github attribute of the maintainer as that's what it's for.
```nix
> builtins.length (lib.filter (i: (lib.toLower i.n) != (lib.toLower i.gh)) (lib.mapAttrsToList (n: v: { inherit n; gh = v.github; }) lib.maintainers))
302
```
---

You can check that in much the same way that you check your channel version.
```bash
λ nix-instantiate --eval --strict -E "with import <nixos-unstable> {}; builtins.map (i: i.github) scorecard.meta.maintainers"
[ "06kellyjac" ]
```
or you can click this link on https://search.nixos.org

![image](https://user-images.githubusercontent.com/9866621/187862629-9b08c694-3491-4d6a-9fb3-2413ba10a42a.png)

---

On the topic of fixing your issue:

There is a line that checks the version is accurate (and version drift is a problem with building go programs) but it's actually commented out at the moment.
However it can only be what's set via ldflags which is `4.6.0` or the fallback of `devel`

I've also validated that the actual copy in nixos-unstable is accurate
```bash
λ nix run github:nixos/nixpkgs/nixos-unstable#scorecard version
         __  ____     ____    ___    ____    _____    ____      _      ____    ____
        / / / ___|   / ___|  / _ \  |  _ \  | ____|  / ___|    / \    |  _ \  |  _ \
       / /  \___ \  | |     | | | | | |_) | |  _|   | |       / _ \   | |_) | | | | |
  _   / /    ___) | | |___  | |_| | |  _ <  | |___  | |___   / ___ \  |  _ <  | |_| |
 (_) /_/    |____/   \____|  \___/  |_| \_\ |_____|  \____| /_/   \_\ |_| \_\ |____/
./scorecard: Security Scorecards

GitVersion:    v4.6.0
GitCommit:     2cbf5afd5460b51fd40939f8c44b32543b1a0bcb
GitTreeState:  clean
BuildDate:     2022-08-18T21:58:35Z
GoVersion:     go1.18.5
Compiler:      gc
Platform:      linux/amd64
```
if you look at the output of your command not only is the git version old but so is the commit, and it's using go 1.17 which we moved from quite a long time ago

Looking at the output you provided I think it's highly likely you have `<nixos-unstable>` channels for both your root user and your normal davidak user

run `nix-channel --list` and `nix-instantiate --eval -E '(import <nixos-unstable> {}).lib.version'` on your normal user and we should have found the issue

From there you can decide whether you keep updating the channel for both or you remove it for one user or the other.

Also for future reference if you check the path e.g. `/nix/store/aabbccdd-packagename-x.y.z/` it will be clear what the **real** version of that package is as determined by nix

`nix-shell '<nixos-unstable>' -p scorecard --run "readlink -f $(which scorecard)"` should probably do that
