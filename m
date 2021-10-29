From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 1.16.5 -> 2.6.0, fix broken build
Date: Fri, 29 Oct 2021 15:44:45 +0000
Message-ID: <143648.rc739342537@nixpkgs.nixlore.dev>
In-Reply-To: <143648.patch.676571688770@nixpkgs.nixlore.dev>
References: <143648@nixpkgs.nixlore.dev> <143648.patch.676571688770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143648#discussion_r739342537
X-GitHub-Login: SuperSandro2000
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

The ``? null`` can be safely removed. They mostly tend to hide bugs around aliases and removed package names and sometimes make overrides fail in a really weird way.
