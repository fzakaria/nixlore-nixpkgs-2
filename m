From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samba: 4.12.6 -> 4.13.3
Date: Wed, 02 Dec 2020 09:59:00 +0000
Message-ID: <105486.rc534038289@nixpkgs.nixlore.dev>
In-Reply-To: <105486.patch.6f64a415e338@nixpkgs.nixlore.dev>
References: <105486@nixpkgs.nixlore.dev> <105486.patch.6f64a415e338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105486#discussion_r534038289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -57,6 +58,8 @@ stdenv.mkDerivation rec {
>      ./patch-source3__libads__kerberos_keytab.c.patch
>      ./4.x-no-persistent-install-dynconfig.patch
>      ./4.x-fix-makeflags-parsing.patch
> +    # Backport, should be removed for version 4.14
> +    ./0001-lib-util-Standardize-use-of-st_-acm-time-ns.patch

Can you use fetchpatch instead? This does not add the patch to nixpkgs and it can be more easily connected to the upstream one.
