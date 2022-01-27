From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river: make XWayland support optional
Date: Thu, 27 Jan 2022 13:53:44 +0000
Message-ID: <157002.rc793626082@nixpkgs.nixlore.dev>
In-Reply-To: <157002.patch.9bdb7643f479@nixpkgs.nixlore.dev>
References: <157002@nixpkgs.nixlore.dev> <157002.patch.9bdb7643f479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157002#discussion_r793626082
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
> @@ -13,10 +13,13 @@
> [...]
> -, libX11
>  , libGL
> +, xwaylandSupport ? true, libX11 ? null
>  }:
>  
> +assert xwaylandSupport -> (libX11 != null);
> +
> +with lib;

Don't introduce `lib` in the entire scope of `stdenv.mkDerivation`, leave it as it was before.
