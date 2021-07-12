From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivy: 0.18.3 -> 0.19.0 -> 0.19.1
Date: Mon, 12 Jul 2021 19:11:02 +0000
Message-ID: <130026.c878525747@nixpkgs.nixlore.dev>
In-Reply-To: <130026@nixpkgs.nixlore.dev>
References: <130026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130026#issuecomment-878525747
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New `nixpkgs-review` result failed for what appears to be an unrelated issue

```
λ nixpkgs-review pr --no-shell --post-result 130026
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/130026/head:refs/nixpkgs-review/1
remote: Enumerating objects: 185, done.
remote: Counting objects: 100% (142/142), done.
remote: Compressing objects: 100% (71/71), done.
remote: Total 185 (delta 94), reused 92 (delta 70), pack-reused 43
Receiving objects: 100% (185/185), 433.28 KiB | 3.67 MiB/s, done.
Resolving deltas: 100% (106/106), completed with 47 local objects.
From https://github.com/NixOS/nixpkgs
   6db0e92064c..085d6f71b94  master                -> refs/nixpkgs-review/0
   88cf2e54db0..e66e0d6ed39  refs/pull/130026/head -> refs/nixpkgs-review/1
$ git worktree add /home/jk/.cache/nixpkgs-review/pr-130026-1/nixpkgs 085d6f71b94887b7b91509ea23e4b5a48044ccaa
Preparing worktree (detached HEAD 085d6f71b94)
Updating files: 100% (26976/26976), done.
HEAD is now at 085d6f71b94 Merge pull request #130002 from fabaff/bump-geopy
$ nix-env --option system x86_64-linux -f /home/jk/.cache/nixpkgs-review/pr-130026-1/nixpkgs -qaP --xml --out-path --show-trace
error: attribute 'gtk3' missing

       at /home/jk/.cache/nixpkgs-review/pr-130026-1/nixpkgs/pkgs/applications/networking/browsers/firefox/wrapper.nix:184:23:

          183|       nativeBuildInputs = [ makeWrapper lndir ];
          184|       buildInputs = [ browser.gtk3 ];
             |                       ^
          185|

       … while evaluating anonymous lambda

       at /home/jk/.cache/nixpkgs-review/pr-130026-1/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:154:17:

          153|           (map (drv: drv.__spliced.hostHost or drv) depsHostHost)
          154|           (map (drv: drv.crossDrv or drv) buildInputs)
             |                 ^
          155|         ]

       … from call site

       … while evaluating 'getOutput'

       at /home/jk/.cache/nixpkgs-review/pr-130026-1/nixpkgs/lib/attrsets.nix:486:23:

          485|   */
          486|   getOutput = output: pkg:
             |                       ^
          487|     if pkg.outputUnspecified or false

       … from call site

       … while evaluating the attribute 'buildInputs' of the derivation 'midori-9.0'

       at /home/jk/.cache/nixpkgs-review/pr-130026-1/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:203:11:

          202|         // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          203|           name =
             |           ^
          204|             let

       … while querying the derivation named 'midori-9.0'
https://github.com/NixOS/nixpkgs/pull/130026 failed to build
$ git worktree prune
```
