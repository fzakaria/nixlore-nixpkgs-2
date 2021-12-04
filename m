From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Sat, 04 Dec 2021 13:24:55 +0000
Message-ID: <146058.rc762426526@nixpkgs.nixlore.dev>
In-Reply-To: <146058.rc762426206@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev> <146058.rc762426206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#discussion_r762426526
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
> @@ -84,75 +100,172 @@ stdenv.mkDerivation rec {
> [...]
> +      popd
> +    '';
>  
> -    runHook postBuild
> -  '';
> +  buildFlags = [
> +    "sdk_install_pkg"
> +  ];

In general, this is a good idea. Apparently, however, dependencies are not properly declared, hence, parallel building fails sometimes. Probably we should even consider `enableParallelBuilding = false` with a comment.
