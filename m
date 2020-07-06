From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake-language-server: build with pygls 0.9.x
Date: Mon, 06 Jul 2020 20:35:10 +0000
Message-ID: <92498.rc450465347@nixpkgs.nixlore.dev>
In-Reply-To: <92498.patch.2a852e4726aa@nixpkgs.nixlore.dev>
References: <92498@nixpkgs.nixlore.dev> <92498.patch.2a852e4726aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92498#discussion_r450465347
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10330,7 +10330,9 @@ in
>  
>    cmake-format = python3Packages.callPackage ../development/tools/cmake-format { };
>  
> -  cmake-language-server = python3Packages.callPackage ../development/tools/cmake-language-server { };
> +  cmake-language-server = python3Packages.callPackage ../development/tools/cmake-language-server {
> +    inherit cmake;

Explicitly specify `cmake`. If the cmake python module was packaged in the future it would break the check phase.
