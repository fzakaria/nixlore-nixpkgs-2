From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-router: init at 0.6.2
Date: Thu, 09 Sep 2021 19:43:26 +0000
Message-ID: <137133.rc705644133@nixpkgs.nixlore.dev>
In-Reply-To: <137133.rc705226360@nixpkgs.nixlore.dev>
References: <137133@nixpkgs.nixlore.dev> <137133.rc705226360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137133#discussion_r705644133
X-GitHub-Login: markuskowa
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

The packages are expected to exist in the repo once you turn a use* option. Let's assume one of the optional packages gets removed or renamed: if they are set `null` by default, then the code will not fail until someone actually uses them. Thus it may take a long time until this error gets discovered. My suggestion (which is common practice in nixpkgs), will fail in that case and uncover the error right away.
That the code gets less bloated this way is also nice.
