From: "simoneruffini" <simoneruffini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootcommander: init at 1.17.00, libopenblt: init at 1.17.00
Date: Sat, 25 May 2024 21:37:08 +0000
Message-ID: <243137.rc1614899859@nixpkgs.nixlore.dev>
In-Reply-To: <243137.rc1614791745@nixpkgs.nixlore.dev>
References: <243137@nixpkgs.nixlore.dev> <243137.rc1614791745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243137#discussion_r1614899859
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libopenblt/default.nix b/pkgs/development/libraries/libopenblt/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "sha256-cWdc6Imd6IBqYQRNEafp3bDDQLgdpE90fxSkY+vzhAM=";
> +  };
> +
> +  preConfigure = "cd ./Host/Source/LibOpenBLT/";
> +
> +  installPhase = ''
> +    install -D $NIX_BUILD_TOP/source/Host/libopenblt.so $out/lib/libopenblt.so
> +    install -D $NIX_BUILD_TOP/source/Host/Source/LibOpenBLT/openblt.h $out/include/openblt.h

During installphase I'm here `/build/source/Host/Source/LibOpenBLT/build` but I need to take my file from here `/build/source/Host/`. I would like to be in the `/build/source` folder so I can correctly type out the path location and don't use something not understandable like `../../../libopenblt.so`
