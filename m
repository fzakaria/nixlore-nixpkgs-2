From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: add extension parameter
Date: Tue, 10 Aug 2021 17:14:02 +0000
Message-ID: <133350.rc686168237@nixpkgs.nixlore.dev>
In-Reply-To: <133350.rc686129322@nixpkgs.nixlore.dev>
References: <133350@nixpkgs.nixlore.dev> <133350.rc686129322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133350#discussion_r686168237
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -13,10 +13,19 @@
> [...]
>  , ... } @ args:
>  
>  (fetchurl (let
> -  basename = baseNameOf (if url != "" then url else builtins.head urls);
> +  tmpFilename =
> +    if downloadName != ""
> +    then downloadName
> +    else baseNameOf (if url != "" then url else builtins.head urls);

From top of my head I don't see an example where one would need to have no extension. We can always change your variant to `${lib.optionalString (extension != "") ".${extension}"}` in the future. So I'm good with either of ways.
