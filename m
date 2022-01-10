From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal_1_2: add support for aarch64-darwin
Date: Mon, 10 Jan 2022 04:53:58 +0000
Message-ID: <154194.rc780891915@nixpkgs.nixlore.dev>
In-Reply-To: <154194.patch.8a50e6eeb1c1@nixpkgs.nixlore.dev>
References: <154194@nixpkgs.nixlore.dev> <154194.patch.8a50e6eeb1c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154194#discussion_r780891915
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11729,7 +11729,7 @@ with pkgs;
>    copper = callPackage ../development/compilers/copper {};
>  
>    inherit (callPackages ../development/compilers/crystal {
> -    llvmPackages = llvmPackages_10;
> +    llvmPackages = if stdenv.system == "aarch64-darwin" then llvmPackages else llvmPackages_10;

Is llvmPackages ahead of llvmPackags_10? maybe pin a specific version to avoid breakage?
