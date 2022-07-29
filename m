From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Fri, 29 Jul 2022 14:24:29 +0000
Message-ID: <170215.rc933326945@nixpkgs.nixlore.dev>
In-Reply-To: <170215.patch.cee9981b32cd@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev> <170215.patch.cee9981b32cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#discussion_r933326945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpfr/default.nix b/pkgs/development/libraries/mpfr/default.nix
> @@ -25,7 +34,12 @@ stdenv.mkDerivation rec {
> [...]
>      lib.optional stdenv.hostPlatform.isSunOS "--disable-thread-safe" ++
> -    lib.optional stdenv.hostPlatform.is64bit "--with-pic";
> +    lib.optional stdenv.hostPlatform.is64bit "--with-pic" ++
> +    lib.optional stdenv.hostPlatform.isPower64 [
> +      # Without this, the `tget_set_d128` test experiences a link
> +      # error due to missing `__dpd_trunctdkf`.
> +      "--disable-decimal-float"
> +    ];

```suggestion
    ++ lib.optional stdenv.hostPlatform.is64bit "--with-pic"
    ++ lib.optional stdenv.hostPlatform.isPower64 [
      # Without this, the `tget_set_d128` test experiences a link
      # error due to missing `__dpd_trunctdkf`.
      "--disable-decimal-float"
    ];
```
