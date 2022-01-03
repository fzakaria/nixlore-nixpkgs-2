From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opencv4: fix installation metadata
Date: Mon, 03 Jan 2022 22:45:51 +0000
Message-ID: <153373.rc777739962@nixpkgs.nixlore.dev>
In-Reply-To: <153373.rc777727351@nixpkgs.nixlore.dev>
References: <153373@nixpkgs.nixlore.dev> <153373.rc777727351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153373#discussion_r777739962
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -333,6 +338,21 @@ stdenv.mkDerivation {
>    postInstall = ''
>      sed -i "s|{exec_prefix}/$out|{exec_prefix}|;s|{prefix}/$out|{prefix}|" \
>        "$out/lib/pkgconfig/opencv4.pc"
> +  ''
> +  # install python distribution information, so other packages can `import opencv`
> +  + lib.optionalString enablePython ''
> +    pushd $NIX_BUILD_TOP/$sourceRoot/modules/python/package

Ok my bad I swear that z3 too, but checking closely it does not look to have those problems
