From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Tue, 13 Aug 2024 13:00:17 +0000
Message-ID: <163583.r2235450765@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#pullrequestreview-2235450765
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not able to run `nixpkgs-review pr` on this PR yet. Please fix, and I'll keep reviewing.
```
$ nixpkgs-review pr 163583
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/163583/head:refs/nixpkgs-review/1
remote: Enumerating objects: 1371, done.
remote: Counting objects: 100% (1019/1019), done.
remote: Compressing objects: 100% (301/301), done.
remote: Total 1371 (delta 851), reused 829 (delta 704), pack-reused 352 (from 1)
Receiving objects: 100% (1371/1371), 3.57 MiB | 26.47 MiB/s, done.
Resolving deltas: 100% (919/919), completed with 265 local objects.
From https://github.com/NixOS/nixpkgs
   037520cf7405..7e95d0361c97  master                -> refs/nixpkgs-review/0
 + 286030d63a42...81075f9f6c8b refs/pull/163583/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/philip/.cache/nixpkgs-review/pr-163583/nixpkgs 7e95d0361c974f1637e64a451c920c4c8bdab31d
Preparing worktree (detached HEAD 7e95d0361c97)
Updating files: 100% (42811/42811), done.
HEAD is now at 7e95d0361c97 Merge pull request #333730 from adamcstephens/incus/from-lxd
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/philip/.cache/nixpkgs-review/pr-163583/nixpkgs nixpkgs-overlays=/tmp/tmp2kt6rud7 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 81075f9f6c8be80945ebb90ee967e5a4925f39cc
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/philip/.cache/nixpkgs-review/pr-163583/nixpkgs nixpkgs-overlays=/tmp/tmp2kt6rud7 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
error:
       … from call site

         at /home/philip/.cache/nixpkgs-review/pr-163583/nixpkgs/pkgs/top-level/all-packages.nix:35832:9:

        35831|
        35832|   fsg = callPackage ../games/fsg {
             |         ^
        35833|     wxGTK = wxGTK28.override {

       … while calling 'callPackageWith'

         at /home/philip/.cache/nixpkgs-review/pr-163583/nixpkgs/lib/customisation.nix:212:35:

          211|   */
          212|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          213|     let

       … from call site

         at /home/philip/.cache/nixpkgs-review/pr-163583/nixpkgs/lib/trivial.nix:957:7:

          956|     { # TODO: Should we add call-time "type" checking like built in?
          957|       __functor = self: f;
             |       ^
          958|       __functionArgs = args;

       … while calling anonymous lambda

         at /home/philip/.cache/nixpkgs-review/pr-163583/nixpkgs/lib/customisation.nix:136:17:

          135|     in
          136|     mirrorArgs (origArgs:
             |                 ^
          137|     let

       error: function 'anonymous lambda' called with unexpected argument 'wxGTK'

       at /home/philip/.cache/nixpkgs-review/pr-163583/nixpkgs/pkgs/games/fsg/default.nix:1:1:

            1| { lib, stdenv, fetchurl, gtk2, glib, pkg-config, libGLU, libGL, wxGTK32, libX11, xorgproto, runtimeShell }:
             | ^
            2|
       Did you mean wxGTK32?
https://github.com/NixOS/nixpkgs/pull/163583 failed to build: Failed to list packages: nix-env failed with exit code 1
$ git worktree remove -f /home/philip/.cache/nixpkgs-review/pr-163583/nixpkgs
```
