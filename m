From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: remove breaking quotes in configure
Date: Mon, 22 Mar 2021 09:08:52 +0000
Message-ID: <117158.rc598534742@nixpkgs.nixlore.dev>
In-Reply-To: <117158.patch.b60895ef2fc2@nixpkgs.nixlore.dev>
References: <117158@nixpkgs.nixlore.dev> <117158.patch.b60895ef2fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117158#discussion_r598534742
X-GitHub-Login: SuperSandro2000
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

```suggestion
    # remove breaking quotes
    sed -i -e 's/\(ac_cv_path_[a-zA-Z]*="\) "\(\$[a-zA-Z]*"\)"/\1\2/' configure
```

Also could this be converted into a patch? This sed is quite complex and we want to notice when the issue is fixed.
