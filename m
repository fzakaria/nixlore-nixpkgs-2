From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Fri, 15 Sep 2023 12:37:58 +0000
Message-ID: <235226.rc1327231208@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1326334240@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1326334240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1327231208
X-GitHub-Login: natsukium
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

Unfortunately, probably not.
I could not find any flags that would set compute capability.
