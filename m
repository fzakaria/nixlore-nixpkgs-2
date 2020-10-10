From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sat, 10 Oct 2020 21:11:27 +0000
Message-ID: <100066.rc502832742@nixpkgs.nixlore.dev>
In-Reply-To: <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r502832742
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -46,29 +49,22 @@ assert ngspiceSupport -> libngspice != null;
> [...]
>  in
>  stdenv.mkDerivation rec {
>  
> -  i18n = libraries.i18n;
> +  i18n = callPackage ./i18n.nix {
> +    src = i18nSrc;
> +    version = i18nVersion;
> +  };

This is called twice eventually - not good. I think it fits more if it's in `default.nix` because it's the entry point of whoever that inspects this derivation.
