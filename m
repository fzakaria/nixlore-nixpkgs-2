From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnm: init, libproxy: use libnm instead of full networkmanager
Date: Sun, 23 Jul 2023 20:24:10 +0000
Message-ID: <241762.rc1271553511@nixpkgs.nixlore.dev>
In-Reply-To: <241762.patch.9c6eb258dfca@nixpkgs.nixlore.dev>
References: <241762@nixpkgs.nixlore.dev> <241762.patch.9c6eb258dfca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241762#discussion_r1271553511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
> @@ -145,15 +146,18 @@ stdenv.mkDerivation rec {
> [...]
> -    modemmanager
> -    readline
> -    newt
>      libsoup
> -    jansson
> -    dbus # used to get directory paths with pkg-config during configuration
> +    mobile-broadband-provider-info
> +    modemmanager

I moved most plugin dependencies out here, so build and runtime closure size should both be significant smaller now.
