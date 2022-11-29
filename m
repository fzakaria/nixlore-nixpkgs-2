From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] Add `haskell.lib.incremental` utility
Date: Tue, 29 Nov 2022 13:26:05 +0000
Message-ID: <203499.rc1034750269@nixpkgs.nixlore.dev>
In-Reply-To: <203499.rc1034150076@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev> <203499.rc1034150076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499#discussion_r1034750269
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -79,6 +79,7 @@ in
>  , enableSeparateBinOutput ? false
>  , enableSeparateDataOutput ? false
>  , enableSeparateDocOutput ? doHaddock
> +, enableSeparateDistOutput ? false

I think it should be renamed. The other ones cause something that would be installed anyways to go to a separate output. This flag moves something that would not have been "installed" otherwise to be moved into an output.

Maybe something starting with `do`? Although there ought to be something less awkward and ambiguous than `doInstallDist`…
