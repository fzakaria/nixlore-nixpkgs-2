From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: add patch against 5.19
Date: Wed, 03 Aug 2022 21:19:08 +0000
Message-ID: <184992.rc937147471@nixpkgs.nixlore.dev>
In-Reply-To: <184992.rc937144924@nixpkgs.nixlore.dev>
References: <184992@nixpkgs.nixlore.dev> <184992.rc937144924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184992#discussion_r937147471
X-GitHub-Login: wegank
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

`lib.optional` is of type `bool -> 'a -> 'a list`, so it should work. Is `lib.optionals` preferred in nixpkgs?
