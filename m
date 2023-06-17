From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmalltalk-vm: flatten at the top-level, use meta.platforms
Date: Sat, 17 Jun 2023 09:27:55 +0000
Message-ID: <238117.rc1233009235@nixpkgs.nixlore.dev>
In-Reply-To: <238117.rc1232873289@nixpkgs.nixlore.dev>
References: <238117@nixpkgs.nixlore.dev> <238117.rc1232873289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238117#discussion_r1233009235
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16678,7 +16678,8 @@ with pkgs;
>  
>    ograc = callPackage ../development/tools/rust/ograc { };
>  
> -  opensmalltalk-vm = callPackage ../development/compilers/opensmalltalk-vm { };
> +  inherit (callPackages ../development/compilers/opensmalltalk-vm { })
> +    squeak-cog-spur squeak-stack-spur newspeak-cog-spur;

Flattening makes the VMs discoverable by `callPackage`. If a package has the argument `opensmalltalk-vm` then the VM that the package uses can't be adjusted later with `override`. Unless  packages that depend on a VM in the attrset have their VM selected for them at `all-packages.nix` with a `callPackge … { inherit (opensmalltalk-vm) …; }` expression.
