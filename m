From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 1.16.5 -> 2.6.0, fix broken build
Date: Fri, 29 Oct 2021 16:51:45 +0000
Message-ID: <143648.rc739395081@nixpkgs.nixlore.dev>
In-Reply-To: <143648.rc739342537@nixpkgs.nixlore.dev>
References: <143648@nixpkgs.nixlore.dev> <143648.rc739342537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143648#discussion_r739395081
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
> @@ -1,6 +1,7 @@
>  { config, stdenv, lib, fetchurl, fetchpatch
>  , perl, pkg-config
>  , libcap, libtool, libxml2, openssl, libuv
> +, enableGSSAPI ? true, libkrb5
>  , enablePython ? config.bind.enablePython or false, python3 ? null

Should I just remote the `? null`, or should I also add `enablePython ? false`? bind by default builds without python3 right now. Simply removing the null will change that behavior.
