From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Fri, 30 Apr 2021 01:38:48 +0000
Message-ID: <106465.rc623529169@nixpkgs.nixlore.dev>
In-Reply-To: <106465.rc622750496@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.rc622750496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r623529169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpnc-scripts/default.nix b/pkgs/tools/networking/vpnc-scripts/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, stdenv, fetchgit
> +, makeWrapper
> +, nettools, gawk, openresolv, coreutils, gnugrep
> +}:
> +
> +let
> +  os = if stdenv.isDarwin then "Darwin" else "Linux";
> +

We don't need to put something on a variable if we only use it once.
