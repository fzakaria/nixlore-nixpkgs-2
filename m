From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Sun, 13 Feb 2022 07:15:40 +0000
Message-ID: <133431.rc805292045@nixpkgs.nixlore.dev>
In-Reply-To: <133431.rc725676036@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev> <133431.rc725676036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#discussion_r805292045
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/leatherman/default.nix b/pkgs/development/libraries/leatherman/default.nix
> @@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
>      owner = "puppetlabs";
>    };
>  
> +  preBuild = ''
> +    cp ${catch}/include/catch/catch.hpp src/Catch-1.10.0/single_include/catch.hpp

Also, nix store and temporary directory may commonly be separate filesystems (e.g. `tmpOnTmpfs`).
