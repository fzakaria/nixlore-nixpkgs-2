From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: split tex output for use with texlive.combine
Date: Tue, 08 Aug 2023 10:38:45 +0000
Message-ID: <247359.rc1286935231@nixpkgs.nixlore.dev>
In-Reply-To: <247359.rc1286563652@nixpkgs.nixlore.dev>
References: <247359@nixpkgs.nixlore.dev> <247359.rc1286563652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247359#discussion_r1286935231
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -103,6 +112,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
>  
> +  # make tex output available to texlive.combine
> +  passthru.tlType = "run";

Good point, I have added the packages used in `Sweave.sty` and similar as dependencies.
