From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: 2022.01 -> 2022.04
Date: Wed, 27 Apr 2022 09:02:22 +0000
Message-ID: <170564.rc859557818@nixpkgs.nixlore.dev>
In-Reply-To: <170564.patch.a389403fc4a8@nixpkgs.nixlore.dev>
References: <170564@nixpkgs.nixlore.dev> <170564.patch.a389403fc4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170564#discussion_r859557818
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -71,6 +74,12 @@ let
>      ];
>      depsBuildBuild = [ buildPackages.stdenv.cc ];
>  
> +    buildInputs = [

Given that these are used for tools, I think they should be nativeBuildInputs? This matters for cross-compilation, e.g. when compiling aarch64 binaries from an amd64 builder you'd want to have the amd64 version of those libs, not the aarch64 version.
