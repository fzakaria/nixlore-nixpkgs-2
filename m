From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librsvg: fix cross
Date: Mon, 30 Aug 2021 21:31:17 +0000
Message-ID: <136231.rc698822527@nixpkgs.nixlore.dev>
In-Reply-To: <136231.rc698803081@nixpkgs.nixlore.dev>
References: <136231@nixpkgs.nixlore.dev> <136231.rc698803081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136231#discussion_r698822527
X-GitHub-Login: alyssais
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

I think it makes sense to have it just before the build inputs, because it changes how they work (somewhat), so it's important to have seen that just before seeing the build inputs.
