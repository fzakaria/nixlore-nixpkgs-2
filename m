From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.9.294 -> 1.9.371
Date: Mon, 12 Sep 2022 09:52:18 +0000
Message-ID: <189133.rc968212996@nixpkgs.nixlore.dev>
In-Reply-To: <189133.patch.50b15ae9e930@nixpkgs.nixlore.dev>
References: <189133@nixpkgs.nixlore.dev> <189133.patch.50b15ae9e930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189133#discussion_r968212996
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
> @@ -114,6 +115,10 @@ stdenv.mkDerivation rec {
>    # Builds in 2+h with 2 cores, and ~10m with a big-parallel builder.
>    requiredSystemFeatures = [ "big-parallel" ];
>  
> +  passthru.tests = {
> +    inherit nix;
> +  };
> +

I'd consider pulling whole `nix.tests` as well, as `nix` is quite important for us.  Though that will probably fail to evaluate until PR #188977
