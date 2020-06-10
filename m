From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micropro: init at 0.4
Date: Wed, 10 Jun 2020 17:57:00 +0000
Message-ID: <89689.rc438309307@nixpkgs.nixlore.dev>
In-Reply-To: <89689.patch.e46c68fd0e31@nixpkgs.nixlore.dev>
References: <89689@nixpkgs.nixlore.dev> <89689.patch.e46c68fd0e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89689#discussion_r438309307
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minipro/default.nix b/pkgs/development/tools/minipro/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    stdenv
> +    libusb1
> +  ];
> +
> +  PKG_CONFIG = "${pkg-config}/bin/pkg-config";
> +
> +  buildPhase = ''
> +    sed -i -e 's/        GIT_BRANCH = .*/        GIT_BRANCH = "master"/g' ./Makefile

The patching should probably be done in the `preConfigure` phase. Also, i think using `substituteInPlace` would be a bit cleaner than using `sed`.
