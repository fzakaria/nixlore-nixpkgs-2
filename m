From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Thu, 29 Apr 2021 05:50:48 +0000
Message-ID: <106465.rc622750496@nixpkgs.nixlore.dev>
In-Reply-To: <106465.patch.12368c04d121@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.patch.12368c04d121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r622750496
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

```suggestion
vpncBinPath = [ nettools gawk coreutils gnugrep ] ++ lib.optional stdenv.isLinux [ openresolv ];
```
