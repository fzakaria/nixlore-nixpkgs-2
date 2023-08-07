From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.icoextract: add exe-thumbnailer
Date: Mon, 07 Aug 2023 02:07:03 +0000
Message-ID: <247020.rc1285311935@nixpkgs.nixlore.dev>
In-Reply-To: <247020.rc1285286737@nixpkgs.nixlore.dev>
References: <247020@nixpkgs.nixlore.dev> <247020.rc1285286737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247020#discussion_r1285311935
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icoextract/default.nix b/pkgs/development/python-modules/icoextract/default.nix
> @@ -22,10 +22,15 @@ buildPythonPackage rec {
>      "icoextract"
>    ];
>  
> +  postInstall = ''
> +    mkdir -p $out/share/thumbnailers
> +    substituteAll ${./exe-thumbnailer.thumbnailer} $out/share/thumbnailers/exe-thumbnailer.thumbnailer

The thumbnailer isn't included in the pypi archive https://pypi.org/project/icoextract/#files
