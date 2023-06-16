From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmalltalk-vm: flatten at the top-level, use meta.platforms
Date: Fri, 16 Jun 2023 23:21:52 +0000
Message-ID: <238117.rc1232873289@nixpkgs.nixlore.dev>
In-Reply-To: <238117.patch.db5c7e86fd0e@nixpkgs.nixlore.dev>
References: <238117@nixpkgs.nixlore.dev> <238117.patch.db5c7e86fd0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238117#discussion_r1232873289
X-GitHub-Login: tjni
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

My personal opinion is that the `opensmalltalk-vm` namespace is nice to keep for discoverability, which can be achieved by using `recurseIntoAttrs`.
