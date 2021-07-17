From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/release-haskell.nix: add agda packages and test to jobset
Date: Sat, 17 Jul 2021 01:28:27 +0000
Message-ID: <130263.rc671587964@nixpkgs.nixlore.dev>
In-Reply-To: <130263.rc670399334@nixpkgs.nixlore.dev>
References: <130263@nixpkgs.nixlore.dev> <130263.rc670399334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130263#discussion_r671587964
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -275,6 +278,8 @@ let
>            jobs.haskellPackages.hopenssl
>            jobs.haskellPackages.hsemail
>            jobs.haskellPackages.hsyslog
> +          # simple regression test for agda which is updated via haskellPackages
> +          jobs.nixosTests.agda

@turion Line 94 and 95 of this PR look like:

```nix
nixosTests.agda = (packagePlatforms pkgs.nixosTests).agda;
agdaPackages = packagePlatforms pkgs.agdaPackages;
```

This means that `nixosTests.agda` and `agdaPackages` will show up on the hydra build report when they break, and the maintainers for these two derivations will get pinged (similar to how cedile shows up in https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-879521411).  The maintainers will always be given at least 7 days to get these derivations working before `haskell-updates` is merged into `master`.

However, putting `agdaPackages` and `nixosTests.agda` into the `mergeable` job implies that these two derivations are "critical" and we can't merge `haskell-updates` without them passing.  This would mean that the @NixOS/haskell team is ultimately responsible with making sure they are working. (The `HACKING.md` has a little more info about the `mergeable` job: https://github.com/NixOS/nixpkgs/blob/haskell-updates/pkgs/development/haskell-modules/HACKING.md.)

While I mostly agree that `nixosTests.agda` and `agdaPackages` are fine to go in our jobset, I don't agree that they should be added to `mergeable` for the following reasons:

- My guess is that the agda-related packages are not used by a large number of Nix users (unlike `hledger`, `niv`, `xmonad`, etc).  Unlike something like `pandoc`, I imagine there are not a lot of reverse dependencies of Agda in Nixpkgs.
- While `haskellPackages.Agda` is basically just a Haskell pacakge, `nixosTests.agda` and `agdaPackages` appear to sometimes fail with agda-related build problems.  I don't think it is reasonable to expect the NixOS/haskell team to figure out these problems and fix them.
- In general, I think we should reduce the number of packages in `mergeable` and instead rely on individual maintainers to fix packages.  I think this is the most sustainable position in the long term (as opposed to the NixOS/haskell team taking on more responsibility over time).
