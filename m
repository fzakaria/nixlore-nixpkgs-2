From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] util-linux: 2.38.1 -> 2.39, add darwin support
Date: Fri, 19 May 2023 23:47:38 +0000
Message-ID: <232713.rc1199501419@nixpkgs.nixlore.dev>
In-Reply-To: <232713.rc1199195485@nixpkgs.nixlore.dev>
References: <232713@nixpkgs.nixlore.dev> <232713.rc1199195485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232713#discussion_r1199501419
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27722,15 +27722,18 @@ with pkgs;
>  
>    usermount = callPackage ../os-specific/linux/usermount { };
>  
> -  util-linux = if stdenv.isLinux then callPackage ../os-specific/linux/util-linux { }
> -              else unixtools.util-linux;
> +  util-linux = (callPackage ../os-specific/linux/util-linux { }).override {

Moved the settings to `default.nix`. Thanks.
