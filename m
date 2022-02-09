From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sketchybar: init at 2.4.3
Date: Wed, 09 Feb 2022 15:14:02 +0000
Message-ID: <158754.c1033867477@nixpkgs.nixlore.dev>
In-Reply-To: <158754@nixpkgs.nixlore.dev>
References: <158754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158754#issuecomment-1033867477
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a build failure on x86_64-darwin.
```
$ nixpkgs-review pr 158754 --system x86_64-darwin
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/158754/head:refs/nixpkgs-review/1
remote: Enumerating objects: 5420, done.
remote: Counting objects: 100% (2764/2764), done.
remote: Compressing objects: 100% (1080/1080), done.
remote: Total 2112 (delta 1415), reused 1510 (delta 894), pack-reused 0
Receiving objects: 100% (2112/2112), 496.48 KiB | 570.00 KiB/s, done.
Resolving deltas: 100% (1415/1415), completed with 206 local objects.
From https://github.com/NixOS/nixpkgs
 * [new branch]              master                -> refs/nixpkgs-review/0
 * [new ref]                 refs/pull/158754/head -> refs/nixpkgs-review/1
$ git worktree add /Users/reckenrode/.cache/nixpkgs-review/pr-158754/nixpkgs 17ba3f719f6212506719ad445d3ac57100966dd3
Preparing worktree (detached HEAD 17ba3f719f6)
Updating files: 100% (29464/29464), done.
HEAD is now at 17ba3f719f6 Merge pull request #157060 from helsinki-systems/drop/gogoclient
$ git merge --no-commit --no-ff 61cfa5d988c66c686907c81a45b23692b0ee9b64
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/reckenrode/.cache/nixpkgs-review/pr-158754/build.nix
error: builder for '/nix/store/jvkqg21rqahvsaymsd1mc98lr7lw9jbj-sketchybar-2.4.3.drv' failed with exit code 2;
       last 10 log lines:
       > building
       > rm -rf ./bin
       > mkdir -p ./bin
       > clang src/manifest.m -std=c99 -Wall -DNDEBUG -Ofast -fvisibility=hidden -target x86_64-apple-macos10.13 -F/System/Library/PrivateFrameworks -framework Carbon -framework Cocoa -framework SkyLight  -o bin/sketchybar_x86
       > In file included from src/manifest.m:15:
       > src/misc/env_vars.h:5:10: fatal error: 'malloc/_malloc.h' file not found
       > #include <malloc/_malloc.h>
       >          ^~~~~~~~~~~~~~~~~~
       > 1 error generated.
       > make: *** [makefile:49: bin/sketchybar_x86] Error 1
       For full logs, run 'nix log /nix/store/jvkqg21rqahvsaymsd1mc98lr7lw9jbj-sketchybar-2.4.3.drv'.
error: 1 dependencies of derivation '/nix/store/a84s57d3v8rx4p8b6w6g7xzk1yr47bhf-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/158754

1 package failed to build:
sketchybar
```
