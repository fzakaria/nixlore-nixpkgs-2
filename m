From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_13.libcxx: fix darwin build
Date: Thu, 25 Nov 2021 17:43:05 +0000
Message-ID: <147289.rc757064469@nixpkgs.nixlore.dev>
In-Reply-To: <147289.rc757053660@nixpkgs.nixlore.dev>
References: <147289@nixpkgs.nixlore.dev> <147289.rc757053660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147289#discussion_r757064469
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12578,6 +12578,8 @@ with pkgs;
>      targetLlvmLibraries = targetPackages.llvmPackages_13.libraries;
>    } // lib.optionalAttrs (stdenv.hostPlatform.isi686 && buildPackages.stdenv.cc.isGNU) {
>      stdenv = gcc7Stdenv;
> +  } // lib.optionalAttrs stdenv.hostPlatform.isDarwin {

I removed this change in the latest commit.
