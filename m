From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-modules: deprecate phases
Date: Tue, 17 Aug 2021 02:57:04 +0000
Message-ID: <134355.rc689997273@nixpkgs.nixlore.dev>
In-Reply-To: <134355.patch.00f496e98755@nixpkgs.nixlore.dev>
References: <134355@nixpkgs.nixlore.dev> <134355.patch.00f496e98755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134355#discussion_r689997273
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-hex.nix b/pkgs/development/beam-modules/fetch-hex.nix
> @@ -1,21 +1,22 @@
> [...]
> +  inherit version;
>  
>    src = fetchurl {
>      url = "https://repo.hex.pm/tarballs/${pkg}-${version}.tar";
>      inherit sha256;
>    };
>  
> -  phases = [ "unpackPhase" "installPhase" ];

I just noticed that this is missing dontBuild here
