From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.icoextract: add exe-thumbnailer
Date: Mon, 07 Aug 2023 00:31:43 +0000
Message-ID: <247020.rc1285286737@nixpkgs.nixlore.dev>
In-Reply-To: <247020.patch.14bfde910dd7@nixpkgs.nixlore.dev>
References: <247020@nixpkgs.nixlore.dev> <247020.patch.14bfde910dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247020#discussion_r1285286737
X-GitHub-Login: bryanasdev000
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

There is a reason to not copy from source https://github.com/jlu5/icoextract/blob/master/exe-thumbnailer.thumbnailer ?
