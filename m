From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Tue, 04 Apr 2023 12:17:07 +0000
Message-ID: <224366.c1495872069@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1495872069
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nix run nixpkgs#nixpkgs-review -- pr 224366 --print-result` failed for me with the below:

nixpkgs-review output
```
$ git worktree add /home/esk/.cache/nixpkgs-review/pr-224366/nixpkgs 328636cafa83bcdf08b2a4f4e6b7fbcbe4ec56b3
Preparing worktree (detached HEAD 328636cafa8)
Updating files: 100% (34342/34342), done.
HEAD is now at 328636cafa8 Merge pull request #224365 from fgaz/qrcp/0.10.0
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/esk/.cache/nixpkgs-review/pr-224366/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff f4b813bfaef3f3c43bd30345be2abca636a4decf
Auto-merging nixos/doc/manual/release-notes/rl-2305.section.md
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/esk/.cache/nixpkgs-review/pr-224366/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
error:
       … while querying the derivation named 'ankisyncd-1.1.0'

       … while evaluating the attribute 'cargoDeps' of the derivation 'ankisyncd-1.1.0'

       at /home/esk/.cache/nixpkgs-review/pr-224366/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:302:7:

          301|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          302|       name =
             |       ^
          303|         let

       … while evaluating the attribute 'buildCommand' of the derivation 'cargo-vendor-dir'

       at /home/esk/.cache/nixpkgs-review/pr-224366/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:302:7:

          301|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          302|       name =
             |       ^
          303|         let

       error: getting status of '/home/esk/.cache/nixpkgs-review/pr-224366/nixpkgs/pkgs/servers/ankisyncd/Cargo.lock': No such file or directory
https://github.com/NixOS/nixpkgs/pull/224366 failed to build
```
(thanks for carrying this forward though! Things look good to me, other than the tiny wording nits and nixpkgs-review not being happy)
