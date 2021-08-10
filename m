From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: add extension parameter
Date: Tue, 10 Aug 2021 16:52:47 +0000
Message-ID: <133350.rc686151496@nixpkgs.nixlore.dev>
In-Reply-To: <133350.rc686129322@nixpkgs.nixlore.dev>
References: <133350@nixpkgs.nixlore.dev> <133350.rc686129322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133350#discussion_r686151496
X-GitHub-Login: rasendubi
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

```suggestion
    if extension != null
    then "download.${extension}"
    else baseNameOf (if url != "" then url else builtins.head urls);
```
