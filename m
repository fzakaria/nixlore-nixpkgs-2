From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Various cross compilation fixes
Date: Wed, 31 Aug 2022 15:26:47 +0000
Message-ID: <187797.rc959727373@nixpkgs.nixlore.dev>
In-Reply-To: <187797.rc959637026@nixpkgs.nixlore.dev>
References: <187797@nixpkgs.nixlore.dev> <187797.rc959637026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187797#discussion_r959727373
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
> @@ -27,6 +28,14 @@ let
> [...]
> +      # Fix cross compilation of extension modules
> +      # https://github.com/pypa/distutils/pull/173
> +      (fetchpatch {
> +        url = "https://github.com/pypa/distutils/commit/22b9bcf2e2d2a66f7dc96661312972e2f6bd9e01.patch";
> +        hash = "sha256-IVb1LLgLIHO6HPn2911uksrLB1jG0MyQetdxkq5wcG4=";
> +        stripLen = 2;
> +        extraPrefix = "setuptools/_distutils/";
> +      })

Not specifically, but yes.
