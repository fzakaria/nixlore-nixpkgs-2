From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: allow loading external extensions
Date: Sat, 29 Aug 2020 16:13:01 +0000
Message-ID: <95114.rc479664492@nixpkgs.nixlore.dev>
In-Reply-To: <95114.patch.2e0a15fce178@nixpkgs.nixlore.dev>
References: <95114@nixpkgs.nixlore.dev> <95114.patch.2e0a15fce178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95114#discussion_r479664492
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20823,6 +20823,12 @@ in
>      lcms = lcms2;
>    };
>  
> +  inkscape-with-extensions = callPackage ../applications/graphics/inkscape/with-extensions.nix {
> +    lndir = xorg.lndir;
> +  };
> +
> +  inkscape-extensions = callPackage ../applications/graphics/inkscape/extensions.nix {};

since this file evaluates as a set of derivations:
```suggestion
  inkscape-extensions = callPackages ../applications/graphics/inkscape/extensions.nix {};
```
