From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: add patch against 5.19
Date: Wed, 03 Aug 2022 15:53:17 +0000
Message-ID: <184992.rc936832815@nixpkgs.nixlore.dev>
In-Reply-To: <184992.patch.9594f1736017@nixpkgs.nixlore.dev>
References: <184992@nixpkgs.nixlore.dev> <184992.patch.9594f1736017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184992#discussion_r936832815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
> @@ -39,7 +56,10 @@ stdenv.mkDerivation rec {
>      fi
>    '';
>  
> -  patches = lib.optionals (lib.versionAtLeast kernel.version "5.18") [ ./prl-tools.patch ];
> +  patches = lib.concatMap

This is pretty short written out so I would prefer that. Also it makes it easier to add more patches later on.
