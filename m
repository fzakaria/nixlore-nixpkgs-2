From: "LuisChDev" <LuisChDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nordvpn: init at 3.15.5
Date: Fri, 28 Apr 2023 05:47:00 +0000
Message-ID: <220616.rc1179952364@nixpkgs.nixlore.dev>
In-Reply-To: <220616.rc1176619271@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev> <220616.rc1176619271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616#discussion_r1179952364
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nordvpn/default.nix b/pkgs/applications/networking/nordvpn/default.nix
> @@ -0,0 +1,82 @@
> +{ autoPatchelfHook, buildFHSEnv, dpkg, fetchurl, lib, stdenv, sysctl
> +, iptables, iproute2, procps, cacert, libxml2, libidn2, zlib, wireguard-tools }:

The dependencies here are taken from the .deb package, which states: `Depends: iptables, iproute2 | iproute, procps, ca-certificates, libxml2, libidn2-0, zlib1g`, plus `wireguard-tools`  which is [stated by the arch wiki to be a dependency](https://wiki.archlinux.org/title/NordVPN). I'm currently connecte using the openvpn setting, so it works. maybe it comes bundled together inside
