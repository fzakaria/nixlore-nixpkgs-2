From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootcommander: init at 1.17.00, libopenblt: init at 1.17.00
Date: Tue, 25 Jul 2023 12:46:08 +0000
Message-ID: <243137.rc1273486371@nixpkgs.nixlore.dev>
In-Reply-To: <243137.rc1271608928@nixpkgs.nixlore.dev>
References: <243137@nixpkgs.nixlore.dev> <243137.rc1271608928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243137#discussion_r1273486371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/bootcommander/default.nix b/pkgs/development/embedded/bootcommander/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "sha256-cWdc6Imd6IBqYQRNEafp3bDDQLgdpE90fxSkY+vzhAM=";
> +  };
> +
> +  preConfigure = "cd ./Host/Source/BootCommander/";
> +
> +  installPhase = ''
> +    ls
> +    cd $NIX_BUILD_TOP/openblt/Host/

Using NIX_BUILD_TOP should be avoided as much as possible as it doesn't need to be /build, eg on darwin it is something else.
