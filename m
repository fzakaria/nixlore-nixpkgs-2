From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: remove breaking quotes in configure
Date: Mon, 22 Mar 2021 10:47:34 +0000
Message-ID: <117158.rc598606681@nixpkgs.nixlore.dev>
In-Reply-To: <117158.rc598534742@nixpkgs.nixlore.dev>
References: <117158@nixpkgs.nixlore.dev> <117158.rc598534742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117158#discussion_r598606681
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/7.0.nix b/pkgs/applications/graphics/ImageMagick/7.0.nix
> @@ -38,6 +38,10 @@ stdenv.mkDerivation {
>  
>    enableParallelBuilding = true;
>  
> +  preConfigure = ''
> +    sed -i -e 's/\(ac_cv_path_[a-zA-Z]*="\) "\(\$[a-zA-Z]*"\)"/\1\2/' configure # remove breaking quotes

I have moved this into a much more readable patch and rebased into a single commit.
