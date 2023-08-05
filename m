From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf3: 21.12 -> 23.4
Date: Sat, 05 Aug 2023 09:27:45 +0000
Message-ID: <244539.rc1285008572@nixpkgs.nixlore.dev>
In-Reply-To: <244539.rc1285003949@nixpkgs.nixlore.dev>
References: <244539@nixpkgs.nixlore.dev> <244539.rc1285003949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244539#discussion_r1285008572
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/abseil-cpp/202301.nix b/pkgs/development/libraries/abseil-cpp/202301.nix
> @@ -18,13 +19,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}"
>    ] ++ lib.optionals (cxxStandard != null) [
>      "-DCMAKE_CXX_STANDARD=${cxxStandard}"
>    ];
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  buildInputs = [ gtest ];

I double checked with `strictDeps` and it cannot be native.
