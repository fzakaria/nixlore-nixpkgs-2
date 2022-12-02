From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 22.3.1
Date: Fri, 02 Dec 2022 15:51:51 +0000
Message-ID: <204125.rc1038281272@nixpkgs.nixlore.dev>
In-Reply-To: <204125.rc1038255383@nixpkgs.nixlore.dev>
References: <204125@nixpkgs.nixlore.dev> <204125.rc1038255383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204125#discussion_r1038281272
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -37,9 +41,15 @@ with lib;
> [...]
> +  version = "22.3.0";
>    branch  = versions.major version;
>  
> +  rust-bindgen' = rust-bindgen.override {
> +    rust-bindgen-unwrapped = rust-bindgen.unwrapped.override {
> +      clang = llvmPackages.clang;
> +    };
> +  };

Maybe the default `rust-bindgen` is worth bumping to newer clang?  (in a different PR, preferably)  Maintainers: @JohnTitor, @Ralith.
