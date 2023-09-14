From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Thu, 14 Sep 2023 17:55:54 +0000
Message-ID: <235226.rc1326334240@nixpkgs.nixlore.dev>
In-Reply-To: <235226.patch.0b93e5623768@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.patch.0b93e5623768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1326334240
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +      --replace "\''${YASM_BIN}" "${yasm}/bin/yasm"
> +
> +    shopt -s globstar
> +    for cmakelists in **/CMakeLists.*; do
> +      sed -i "s/OpenSSL::OpenSSL/OpenSSL::SSL/g" $cmakelists
> +      ${lib.optionalString (lib.versionOlder cudaVersion "11.8") ''
> +        sed -i 's/-gencode=arch=compute_89,code=sm_89//g' $cmakelists
> +        sed -i 's/-gencode=arch=compute_90,code=sm_90//g' $cmakelists

Is this dropping the support for 89, 90? Is there a way to specify the list of gencodes for which to build the kernels?
