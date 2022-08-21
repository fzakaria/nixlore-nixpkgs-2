From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daemontools: add manpages from Debian
Date: Sun, 21 Aug 2022 21:12:32 +0000
Message-ID: <186354.rc950900819@nixpkgs.nixlore.dev>
In-Reply-To: <186354.patch.2507e7c69f52@nixpkgs.nixlore.dev>
References: <186354@nixpkgs.nixlore.dev> <186354.patch.2507e7c69f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186354#discussion_r950900819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/daemontools/default.nix b/pkgs/tools/admin/daemontools/default.nix
> @@ -1,5 +1,11 @@
> -{ fetchurl, bash, glibc, lib, stdenv }:
> +{ fetchurl, bash, glibc, lib, stdenv, installShellFiles }:
>  
> +let
> +  man-pages = fetchurl {
> +    url = "https://salsa.debian.org/debian/daemontools/-/archive/debian/1%250.76-8/daemontools-debian-1%250.76-8.tar.gz?path=debian/daemontools-man";

I was thinking about this earlier but didn't have a good solution: how do we make sure those match the version of daemontools? We probably just need to watchout when updating.
