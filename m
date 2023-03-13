From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faustPhhysicalModeling 2.20.2 -> faustPhysicalModeling 2.50.6
Date: Mon, 13 Mar 2023 17:29:52 +0000
Message-ID: <221004.c1466592894@nixpkgs.nixlore.dev>
In-Reply-To: <221004@nixpkgs.nixlore.dev>
References: <221004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221004#issuecomment-1466592894
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anpin Thanks for re-opening!

I get:
```
nixpkgs-review pr 221004
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/221004/head:refs/nixpkgs-review/1
remote: Enumerating objects: 9275, done.
remote: Counting objects: 100% (4095/4095), done.
remote: Compressing objects: 100% (96/96), done.
remote: Total 9275 (delta 4031), reused 4042 (delta 3999), pack-reused 5180
Receiving objects: 100% (9275/9275), 9.19 MiB | 3.82 MiB/s, done.
Resolving deltas: 100% (6499/6499), completed with 1119 local objects.
From https://github.com/NixOS/nixpkgs
   660e32a9ffb..f834dfad8f6  master                -> refs/nixpkgs-review/0
   7f17cacb6ad..073b5a3352a  refs/pull/221004/head -> refs/nixpkgs-review/1
$ git worktree add /home/bart/.cache/nixpkgs-review/pr-221004/nixpkgs f834dfad8f6c63e643da252ca43a7d15775d3734
Preparing worktree (detached HEAD f834dfad8f6)
Updating files: 100% (33935/33935), done.
HEAD is now at f834dfad8f6 nimdow: Add nixos windowmanager option
$ git merge --no-commit --no-ff 073b5a3352a26223f196ad22082e92b9d54cff03
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/bart/.cache/nixpkgs-review/pr-221004/build.nix
error: build of '/nix/store/6xy3jlkv88h4nymz5p6ysvwm4zw0zlf1-faustPhysicalModeling-2.50.6.drv' on 'ssh://nixBuild@builder' failed: builder for '/nix/store/6xy3jlkv88h4nymz5p6ysvwm4zw0zlf1-faustPhysicalModeling-2.50.6.drv' failed with exit code 2;
       last 10 log lines:
       >               end prepare2 (duration : 0.000178099)
       >
       >         end compileMultiSignal (duration : 0.209209)
       >
       > end generateCode (duration : 0.270391)
       > bass.cpp:13751:10: fatal error: bass.h: No such file or directory
       > 13751 | #include <bass.h>
       >       |          ^~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:223: bass.o] Error 1
       For full logs, run 'nix log /nix/store/6xy3jlkv88h4nymz5p6ysvwm4zw0zlf1-faustPhysicalModeling-2.50.6.drv'.
error: builder for '/nix/store/6xy3jlkv88h4nymz5p6ysvwm4zw0zlf1-faustPhysicalModeling-2.50.6.drv' failed with exit code 1;
       last 10 log lines:
       >                 end prepare2 (duration : 0.000178099)
       >
       >         end compileMultiSignal (duration : 0.209209)
       >
       > end generateCode (duration : 0.270391)
       > bass.cpp:13751:10: fatal error: bass.h: No such file or directory
       > 13751 | #include <bass.h>
       >       |          ^~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:223: bass.o] Error 1
       For full logs, run 'nix log /nix/store/6xy3jlkv88h4nymz5p6ysvwm4zw0zlf1-faustPhysicalModeling-2.50.6.drv'.
error: 1 dependencies of derivation '/nix/store/6bqv5hk5hgy5g3jdljx7ywyx7b7wzd0i-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/221004

1 package failed to build:
faustStk

$ /nix/store/s1ijvxrigqwmikq31nzy9ibm4b6lp2fr-nix-2.13.3/bin/nix-shell /home/bart/.cache/nixpkgs-review/pr-221004/shell.nix
```
