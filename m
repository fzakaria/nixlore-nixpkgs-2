From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyper: 2.1.2 -> 3.1.0-canary.4
Date: Wed, 24 Jun 2020 11:39:43 +0000
Message-ID: <91153.c648768400@nixpkgs.nixlore.dev>
In-Reply-To: <91153@nixpkgs.nixlore.dev>
References: <91153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91153#issuecomment-648768400
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to start `hyper` with `nixpkgs-review`:
```
$ nixpkgs-review pr 91153
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/91153/head:refs/nixpkgs-review/1
$ git worktree add /home/timstott/.cache/nixpkgs-review/pr-91153-3/nixpkgs d8d19f249793966d1cce391d54203cc717764e63
Preparing worktree (detached HEAD d8d19f24979)
Updating files: 100% (21962/21962), done.
HEAD is now at d8d19f24979 Merge pull request #91159 from Anton-Latukha/upd-mp4v2-4.1.3
$ git merge --no-commit e9a6ea1530216f43e4ec7dd2a2384e8c3529998f
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/timstott/.cache/nixpkgs-review/pr-91153-3/build.nix
https://github.com/NixOS/nixpkgs/pull/91153
1 package built:
hyper

$ nix-shell /home/timstott/.cache/nixpkgs-review/pr-91153-3/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-91153-3]$ hyper
A JavaScript error occurred in the main process
Uncaught Exception:
Error: `node-pty` failed to load. Typically this means that it was built incorrectly. Please check the `readme.md` to more info.
    at createNodePtyError (/nix/store/0ph3d5hrzbxd5vfl9prsld6pnv0ya5za-hyper-3.0.2/opt/Hyper/resources/app.asar/session.js:11:3)
    at Object.<anonymous> (/nix/store/0ph3d5hrzbxd5vfl9prsld6pnv0ya5za-hyper-3.0.2/opt/Hyper/resources/app.asar/session.js:19:9)
    at Object.<anonymous> (/nix/store/0ph3d5hrzbxd5vfl9prsld6pnv0ya5za-hyper-3.0.2/opt/Hyper/resources/app.asar/session.js:191:3)
    at Module._compile (internal/modules/cjs/loader.js:711:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:722:10)
    at Module.load (internal/modules/cjs/loader.js:620:32)
    at tryModuleLoad (internal/modules/cjs/loader.js:559:12)
    at Function.Module._load (internal/modules/cjs/loader.js:551:3)
    at Function._load (/nix/store/0ph3d5hrzbxd5vfl9prsld6pnv0ya5za-hyper-3.0.2/opt/Hyper/resources/app.asar/plugins.js:77:29)
    at Module.require (internal/modules/cjs/loader.js:658:17)
```
System details
```
$ nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.3.6, channels(timstott): "home-manager-20.03, nixpkgs-unstable-20.09pre230446.a84cbb60f02", channels(root): "nixos-20.09pre231646.4cdd64d9078, nixos-hardware", nixpkgs: /nix/var/nix/profile
s/per-user/root/channels/nixos
```
