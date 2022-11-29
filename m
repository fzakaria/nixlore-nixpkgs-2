From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] Add `haskell.lib.incremental` utility
Date: Tue, 29 Nov 2022 13:31:20 +0000
Message-ID: <203499.rc1034756143@nixpkgs.nixlore.dev>
In-Reply-To: <203499.patch.a34d1d5f6196@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev> <203499.patch.a34d1d5f6196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499#discussion_r1034756143
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
> @@ -463,4 +463,59 @@ rec {
> [...]
> +  # "incrementally", meaning that a "full" rebuild is only done once every
> +  # interval and all rebuilds in between are "incremental", meaning that each
> +  # incremental build reuses the `dist` directory from the last full rebuild.
> +  #
> +  # This only works for packages that use `git` for their source.
> +  incremental = { interval }: pkg:
> +    let
> +      requiredNixVersion = "2.12.0pre20221128_32c182b";

Please remove this function from the PR. If I understand it correctly, it depends on https://github.com/NixOS/nix/pull/7362 – “presuming it is merged” is presumed too much. In general I also want to keep anything out of `haskell.lib` that depends on unreleased Nix features.

Presumed too much also in the sense that I believe the `fetchGit` feature will be quite controversial.
