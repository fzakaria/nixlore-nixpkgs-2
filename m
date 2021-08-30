From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librsvg: fix cross
Date: Mon, 30 Aug 2021 20:57:11 +0000
Message-ID: <136231.rc698803081@nixpkgs.nixlore.dev>
In-Reply-To: <136231.patch.a8fa5769facd@nixpkgs.nixlore.dev>
References: <136231@nixpkgs.nixlore.dev> <136231.patch.a8fa5769facd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136231#discussion_r698803081
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -31,11 +33,17 @@ stdenv.mkDerivation rec {
>      sha256 = "//thsIzVKCqq4UegKzBRZqdCb60iqLlCdwjw8vxCbrw=";
>    };
>  
> +  cargoVendorDir = "vendor";
> +
> +  strictDeps = true;

Might be nicer to move this closer the other build customization flags. After `makeFlags` I would say, but we have not settled on a location yet: https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887, https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md
