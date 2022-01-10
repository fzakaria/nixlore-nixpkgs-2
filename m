From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal_1_2: add support for aarch64-darwin
Date: Mon, 10 Jan 2022 05:18:36 +0000
Message-ID: <154194.rc780897014@nixpkgs.nixlore.dev>
In-Reply-To: <154194.rc780891915@nixpkgs.nixlore.dev>
References: <154194@nixpkgs.nixlore.dev> <154194.rc780891915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154194#discussion_r780897014
X-GitHub-Login: winterqt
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

It is ahead of llvmPackages_10, yes. (llvmPackages_10 and below are broken on aarch64-darwin.)

What would be the best version to pin it to, in your opinion? I'm guessing llvmPackages_11 would be the best since it's the closest version to llvmPackages_10. (Why do we pin to llvmPackages_10, anyways? Does upstream recommend/only support some versions or something?)
