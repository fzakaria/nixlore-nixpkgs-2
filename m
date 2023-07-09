From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmalltalk-vm: flatten at the top-level, use meta.platforms
Date: Sun, 09 Jul 2023 08:39:40 +0000
Message-ID: <238117.rc1257440126@nixpkgs.nixlore.dev>
In-Reply-To: <238117.rc1232873289@nixpkgs.nixlore.dev>
References: <238117@nixpkgs.nixlore.dev> <238117.rc1232873289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238117#discussion_r1257440126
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

@SuperSandro2000 do we have a policy on attrsets of packages in all-packages.nix?
