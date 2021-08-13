From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] live555: fix eval on unsupported platforms
Date: Fri, 13 Aug 2021 10:10:25 +0000
Message-ID: <133732.c898348902@nixpkgs.nixlore.dev>
In-Reply-To: <133732@nixpkgs.nixlore.dev>
References: <133732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133732#issuecomment-898348902
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the new output:

```
╰─ % nixpkgs-review pr 133732
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/133732/head:refs/nixpkgs-review/1
remote: Enumerating objects: 657, done.
remote: Counting objects: 100% (541/541), done.
remote: Compressing objects: 100% (159/159), done.
remote: Total 657 (delta 417), reused 451 (delta 371), pack-reused 116
Receiving objects: 100% (657/657), 836.04 KiB | 13.48 MiB/s, done.
Resolving deltas: 100% (429/429), completed with 151 local objects.
From https://github.com/NixOS/nixpkgs
 * [new branch]              master                -> refs/nixpkgs-review/0
 * [new ref]                 refs/pull/133732/head -> refs/nixpkgs-review/1
$ git worktree add /Users/joerg/.cache/nixpkgs-review/pr-133732/nixpkgs 95c7f7ed587025f4f65eaf2b623d09ff9333a963
Preparing worktree (detached HEAD 95c7f7ed587)
Updating files: 100% (27402/27402), done.
HEAD is now at 95c7f7ed587 Merge pull request #118583 from rnhmjoj/roaming
$ nix-env --option system aarch64-darwin -f /Users/joerg/.cache/nixpkgs-review/pr-133732/nixpkgs -qaP --xml --out-path --show-trace
error: attribute 'aarch64-darwin' missing

       at /Users/joerg/.cache/nixpkgs-review/pr-133732/nixpkgs/pkgs/development/libraries/live555/default.nix:29:22:

           28|
           29|     ./genMakefiles ${{
             |                      ^
           30|       x86_64-darwin = "macosx";

       … while evaluating the attribute 'configurePhase' of the derivation 'live555-2019.11.22'

       at /Users/joerg/.cache/nixpkgs-review/pr-133732/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:203:11:

          202|         // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          203|           name =
             |           ^
          204|             let

       … while querying the derivation named 'live555-2019.11.22'
https://github.com/NixOS/nixpkgs/pull/133732 failed to build
$ git worktree prune
nixpkgs-review pr 133732  15.72s user 4.35s system 78% cpu 25.573 total
```
