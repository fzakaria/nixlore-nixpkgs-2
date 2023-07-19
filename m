From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnm: init, libproxy: use libnm instead of full networkmanager
Date: Wed, 19 Jul 2023 12:15:46 +0000
Message-ID: <241762.rc1267988948@nixpkgs.nixlore.dev>
In-Reply-To: <241762.rc1265921825@nixpkgs.nixlore.dev>
References: <241762@nixpkgs.nixlore.dev> <241762.rc1265921825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241762#discussion_r1267988948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
> @@ -145,15 +146,18 @@ stdenv.mkDerivation rec {
>      ppp
>      libndp
>      curl
> -    mobile-broadband-provider-info
> +    jansson
> +    dbus # used to get directory paths with pkg-config during configuration
> +  ] ++ lib.optionals libnmOnly [

oh, right, derp
