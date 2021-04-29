From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Thu, 29 Apr 2021 05:54:57 +0000
Message-ID: <106465.rc622752134@nixpkgs.nixlore.dev>
In-Reply-To: <106465.rc622750496@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.rc622750496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r622752134
X-GitHub-Login: tricktron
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

I'd save the conditional binPath in a variable to use it afterwards.
