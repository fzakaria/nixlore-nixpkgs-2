From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemacs: fix cross-compilation
Date: Fri, 20 Jan 2023 04:19:20 +0000
Message-ID: <209417.rc1082096787@nixpkgs.nixlore.dev>
In-Reply-To: <209417.rc1081483402@nixpkgs.nixlore.dev>
References: <209417@nixpkgs.nixlore.dev> <209417.rc1081483402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209417#discussion_r1082096787
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/qemacs/default.nix b/pkgs/applications/editors/qemacs/default.nix
> @@ -9,12 +15,42 @@ stdenv.mkDerivation rec {
>      sha256 = "156z4wpj49i6j388yjird5qvrph7hz0grb4r44l4jf3q8imadyrg";
>    };
>  
> -  buildInputs = [ libpng libX11 libXext libXv ];
> +  buildInputs = lib.optionals enableX11 [ libpng libX11 libXext libXv ];
> +

> removed unneeded `configurePlatforms = [ ];` , the build system just ignores them

It was probably needed for https://github.com/NixOS/nixpkgs/pull/209418; I wrote both PRs and then tried to separate them into two commits.
