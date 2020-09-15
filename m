From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 1.3.3 -> 1.4.0 -> 1.5.0
Date: Tue, 15 Sep 2020 09:04:00 +0000
Message-ID: <97975.rc488506218@nixpkgs.nixlore.dev>
In-Reply-To: <97975.rc488405287@nixpkgs.nixlore.dev>
References: <97975@nixpkgs.nixlore.dev> <97975.rc488405287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97975#discussion_r488506218
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9580,15 +9580,22 @@ in
> [...]
> +    llvmPackages = llvmPackages_10;
> +  };
> +  rust_1_46 = callPackage ../development/compilers/rust/1_46.nix {
> +    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
> +    llvmPackages = llvmPackages_10;
>    };
> -  rust = rust_1_45;
> +  rust = rust_1_46;

:+1: 
ofborg might have done a build already but I'm not too familiar with where to look for that
https://github.com/NixOS/nixpkgs/pull/96890#issuecomment-684509529

I don't plan on merging this until `rust_1_46` is in master either as default or as a separate optional version.

#96890
