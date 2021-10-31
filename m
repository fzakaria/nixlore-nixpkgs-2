From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcan.arcan: fix static openal issues
Date: Sun, 31 Oct 2021 20:35:22 +0000
Message-ID: <143294.rc739872890@nixpkgs.nixlore.dev>
In-Reply-To: <143294.patch.59af9bd85580@nixpkgs.nixlore.dev>
References: <143294@nixpkgs.nixlore.dev> <143294.patch.59af9bd85580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143294#discussion_r739872890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/arcan/default.nix b/pkgs/desktops/arcan/arcan/default.nix
> @@ -121,11 +101,54 @@ stdenv.mkDerivation rec {
> [...]
> +    + (lib.optionalString useStaticLibuvc ''
> +      cp -a ${libuvc-src}/ libuvc
> +      chmod --recursive 744 libuvc
> +    '')
> +    + (lib.optionalString useBuiltinLua ''
> +      cp -a ${luajit-src}/ luajit
> +      chmod --recursive 744 luajit
> +    '') +

The () here are optional and not required.
