From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] Add `haskell.lib.incremental` utility
Date: Mon, 28 Nov 2022 23:24:00 +0000
Message-ID: <203499.rc1034150076@nixpkgs.nixlore.dev>
In-Reply-To: <203499.patch.a34d1d5f6196@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev> <203499.patch.a34d1d5f6196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499#discussion_r1034150076
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -79,6 +79,7 @@ in
>  , enableSeparateBinOutput ? false
>  , enableSeparateDataOutput ? false
>  , enableSeparateDocOutput ? doHaddock
> +, enableSeparateDistOutput ? false

I guess this is slightly different  than options like `enableSeparateBinOutput`, `enableSeparateDataOutput`, etc.

Even if  `enableSeparateBinOutput` and `enableSeparateDataOutput` are set to `false`, the binary and data files still get into the single, main output.  But if `enableSeparateDistOutput` is `false`, then the `dist/build/` directory just completely doesn't get output at all.

I think this is fine as-is (and is likely what most users would expect to happen), but maybe you could add a comment here just clarifying this?
