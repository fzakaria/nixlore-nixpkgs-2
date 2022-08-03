From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: add patch against 5.19
Date: Wed, 03 Aug 2022 21:57:56 +0000
Message-ID: <184992.rc937171741@nixpkgs.nixlore.dev>
In-Reply-To: <184992.rc937144924@nixpkgs.nixlore.dev>
References: <184992@nixpkgs.nixlore.dev> <184992.rc937144924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184992#discussion_r937171741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
> @@ -39,7 +56,8 @@ stdenv.mkDerivation rec {
>      fi
>    '';
>  
> -  patches = lib.optionals (lib.versionAtLeast kernel.version "5.18") [ ./prl-tools.patch ];
> +  patches = lib.optional (lib.versionAtLeast kernel.version "5.18") ./prl-tools-5.18.patch
> +    ++ lib.optional (lib.versionAtLeast kernel.version "5.19") ./prl-tools-5.19.patch;

Does not really matter as long as we don't end up with nested lists
