From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 22.3.1
Date: Fri, 02 Dec 2022 15:52:53 +0000
Message-ID: <204125.rc1038282296@nixpkgs.nixlore.dev>
In-Reply-To: <204125.rc1038255383@nixpkgs.nixlore.dev>
References: <204125@nixpkgs.nixlore.dev> <204125.rc1038255383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204125#discussion_r1038282296
X-GitHub-Login: K900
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

Unfortunately the proper solution here is probably to version bindgen (if not rust), as different packages will want a different LLVM in the closure.
