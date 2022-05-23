From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Mon, 23 May 2022 21:20:55 +0000
Message-ID: <120479.c1135148821@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-1135148821
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the safest way to proceed is to change the current commit to rename the package to `manimce`, and then add a separate commit that deletes the old `manim` and renames `manimce` to `manim`. Then this should be ready to merge...

Sounds like a plan @collares! Unfortunately `nixpkgs-review pr 120479` now fails with some bizarre errors:

```
> nixpkgs-review pr 120479
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/120479/head:refs/nixpkgs-review/1
$ git worktree add /home/.../.cache/nixpkgs-review/pr-120479-18/nixpkgs a0b95bb245ac5f6da250d6b6b12b596f3c6fd6df
Bereite Arbeitsverzeichnis vor (losgelöster HEAD a0b95bb245a)
Aktualisiere Dateien: 100% (30603/30603), fertig.
HEAD ist jetzt bei a0b95bb245a Merge pull request #174168 from fabaff/hahomematic-bump
$ nix-env --option system x86_64-linux -f /home/.../.cache/nixpkgs-review/pr-120479-18/nixpkgs -qaP --xml --out-path --show-trace
error: undefined variable 'TestMore'

       at /home/.../.cache/nixpkgs-review/pr-120479-18/nixpkgs/pkgs/top-level/perl-packages.nix:16951:87:

        16950|     };
        16951|     buildInputs = [ DevelHide FileShareDirInstall ParallelForkManager TestDifferences TestMore TestPod TestPodCoverage TestWarnings ];
             |                                                                                       ^
        16952|     propagatedBuildInputs = [ DataDumperConcise DBMDeep DevelCheckOS FileFindRule FileShareDir ];
....
....
       at /home/..../.cache/nixpkgs-review/pr-120479-18/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:278:7:

          277|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          278|       name =
             |       ^
          279|         let

       … while querying the derivation named 'perl5.32.1-Number-Phone-3.8004'
https://github.com/NixOS/nixpkgs/pull/120479 failed to build
$ git worktree prune

```

but it looks like it doesn't have to do anything with my recent commits, i hope....
