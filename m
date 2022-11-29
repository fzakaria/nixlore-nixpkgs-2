From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] Add `haskell.lib.incremental` utility
Date: Tue, 29 Nov 2022 16:01:04 +0000
Message-ID: <203499.rc1034948433@nixpkgs.nixlore.dev>
In-Reply-To: <203499.rc1034756143@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev> <203499.rc1034756143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499#discussion_r1034948433
X-GitHub-Login: Gabriella439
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

Just to clarify: I don't intend to merge this PR until the upstream change to Nix is merged *and released* (e.g. as Nix 2.12.0 or whatever version it comes out in), upon which I'd change `requiredNixVersion` here to reflect the Nix version releasing the `fetchGit` feature.  I expect it could be a while before this PR can be safely merged, so I'm not in a rush.

As I mentioned in the pull request discussion, the only reason I opened up this PR right now is not because I'm in a hurry to merge this change, but rather so that this Nixpkgs PR can inform the upstream PR to Nix.
