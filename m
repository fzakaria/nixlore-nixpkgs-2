From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl: fix reproducibility issue
Date: Mon, 18 Sep 2023 11:34:10 +0000
Message-ID: <230429.rc1328588588@nixpkgs.nixlore.dev>
In-Reply-To: <230429.rc1186817489@nixpkgs.nixlore.dev>
References: <230429@nixpkgs.nixlore.dev> <230429.rc1186817489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230429#discussion_r1328588588
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gegl/default.nix b/pkgs/development/libraries/gegl/default.nix
> @@ -47,6 +47,10 @@ stdenv.mkDerivation rec {
>      sha256 = "CkzbQWNeQGoISc0NPwPK99l8q4qhPShwfVMtAInVYSY=";
>    };
>  
> +  patches = [
> +    ./reproducibility_fix.patch

> its pretty reasonable to tune the thread count/cache size to the machine running it and it only becomes a problem when you care about reproducibility

Tuning to the thread count/cache size of the machine running it can definitely be helpful. When it's determined at compile-time, though (which is likely for most other distro's, not just NixOS), it's optimizing for the thread count/cache size of the build machine. That doesn't really seem helpful, regardless of whether you care about reproducibility :) .
