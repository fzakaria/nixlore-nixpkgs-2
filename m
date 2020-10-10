From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sat, 10 Oct 2020 21:04:51 +0000
Message-ID: <100066.rc502832179@nixpkgs.nixlore.dev>
In-Reply-To: <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r502832179
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -21,11 +21,14 @@
> [...]
> -, versions ? { }
> +, kicadSrc
> +, kicadVersion
> +, i18nSrc
> +, i18nVersion
>  , oceSupport ? false
>  , opencascade
>  , withOCCT ? true

Using `*Support` variables and `with*` together is misleading, but it's an API that's already exposed. It could be deprecated rather nicely with an assertion as well (`lib.assertions.assertMsg` I think is good).
