From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway-unwrapped: rename wlroots_0_16 argument to wlroots
Date: Mon, 12 Jun 2023 22:47:12 +0000
Message-ID: <237044.rc1227315038@nixpkgs.nixlore.dev>
In-Reply-To: <237044.patch.898559e730be@nixpkgs.nixlore.dev>
References: <237044@nixpkgs.nixlore.dev> <237044.patch.898559e730be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237044#discussion_r1227315038
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -13,21 +13,15 @@
> [...]
> -let sd-bus-provider = if systemdSupport then "libsystemd" else "basu"; in
> -
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "sway-unwrapped";
>    version = "1.8.1";
>  
> +  inherit enableXWayland systemdSupport isNixOS;

Optional: We could also inherit `trayEnabled` and `dbusSupport` for consistency.
