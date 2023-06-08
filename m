From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx_psw,sgx_sdk: 2.16 -> 2.17
Date: Thu, 08 Jun 2023 07:25:00 +0000
Message-ID: <181083.c1582038668@nixpkgs.nixlore.dev>
In-Reply-To: <181083@nixpkgs.nixlore.dev>
References: <181083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181083#issuecomment-1582038668
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @rvolosatovs ! I'd like to help move this forward, and perhaps we may as well bump the version to the latest (2.19).

## local builds
I could build the sdk locally, but I am struggling with my environment to test it.

## output of `nixpkgs-review`
Running `nixpkgs-review` yields:

```
3 packages marked as broken and skipped:
sgx-psw sgx-sdk sgx-ssl
```

Full output:


```
$ nix run nixpkgs#nixpkgs-review -- pr 181083
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/181083/head:refs/nixpkgs-review/1
$ git worktree add /home/sylvain/.cache/nixpkgs-review/pr-181083-10/nixpkgs f09cd3b7de97224518dbded5af5fcf857aec1ee5
Preparing worktree (detached HEAD f09cd3b7de9)
Updating files: 100% (35568/35568), done.
HEAD is now at f09cd3b7de9 coqPackages.QuickChick: 1.6.4 → 1.6.5
$ git merge --no-commit --no-ff c843ac2977ea0c701e3fbfbd9764aa9c78eb0f11
Auto-merging pkgs/os-specific/linux/sgx/psw/default.nix
Auto-merging pkgs/os-specific/linux/sgx/sdk/default.nix
Automatic merge went well; stopped before committing as requested

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/181083

3 packages marked as broken and skipped:
sgx-psw sgx-sdk sgx-ssl

$ /nix/store/k6ciawnknm1yxxiwm4pih008rijyn9wh-nix-2.15.1/bin/nix-shell /home/sylvain/.cache/nixpkgs-review/pr-181083-10/shell.nix
```

## hardware tests
I am also struggling with my environment here too as I get the following when running the hardware tests, not just for this PR but also for the current sgx-sdk version in nixpkgs stable. _Note that this is on a machine with sgx support._

```
*** Running test Cxx11SGXDemo-HW ***

Error: Unexpected error occurred.
Enter a character before exit ...
```

/cc @veehaitch
