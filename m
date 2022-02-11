From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qFlipper: re-init at 0.8.2
Date: Fri, 11 Feb 2022 00:32:04 +0000
Message-ID: <159057.rc804264652@nixpkgs.nixlore.dev>
In-Reply-To: <159057.rc804253026@nixpkgs.nixlore.dev>
References: <159057@nixpkgs.nixlore.dev> <159057.rc804253026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159057#discussion_r804264652
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1043,7 +1043,9 @@ with pkgs;
>  
>    pferd = callPackage ../tools/misc/pferd {};
>  
> -  qflipper = callPackage ../tools/misc/qflipper { };
> +  qFlipper = libsForQt515.callPackage ../tools/misc/qflipper { };
> +
> +  qflipper = qFlipper;

I've saved the original naming for backward compatibility. Since the package has name "qFlipper", I find it only appropriate to change it in the attrset. There are plenty of packages having strange-ish names

Will move to aliases, though, thanks :heart:
