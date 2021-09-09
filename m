From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-router: init at 0.6.2
Date: Thu, 09 Sep 2021 19:11:31 +0000
Message-ID: <137133.rc705624111@nixpkgs.nixlore.dev>
In-Reply-To: <137133.rc705226360@nixpkgs.nixlore.dev>
References: <137133@nixpkgs.nixlore.dev> <137133.rc705226360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137133#discussion_r705624111
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linux-router/default.nix b/pkgs/tools/networking/linux-router/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +{ stdenv, lib, pkgs, fetchFromGitHub
> +
> +# Dependencies
> +, bash , procps , iproute2 , dnsmasq , iptables
> +
> +# WiFi hotspot dependencies
> +, hostapd , iw
> +, wirelesstools ? null # for iwconfig

I thought that this would make the packages truly optional in that you don't even need them to exist in the repo at all. Is it considered more 'clean' to just require them to exist so the code is less bloated (also regarding the asserts below)
