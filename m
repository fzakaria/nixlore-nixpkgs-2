From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Thu, 21 Jul 2022 10:06:33 +0000
Message-ID: <181821.rc926497229@nixpkgs.nixlore.dev>
In-Reply-To: <181821.rc922875405@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.rc922875405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r926497229
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nanopb/default.nix b/pkgs/development/libraries/nanopb/default.nix
> @@ -27,7 +28,7 @@ stdenv.mkDerivation rec {
>      "-DBUILD_SHARED_LIBS=ON" # generate $out/lib/libprotobuf-nanopb.so{.0,}
>      "-DBUILD_STATIC_LIBS=ON" # generate $out/lib/libprotobuf-nanopb.a
>      "-Dnanopb_PROTOC_PATH=${buildPackages.protobuf}/bin/protoc"
> -  ];
> +  ] ++ (if mallocBuild then [ "-DCMAKE_C_FLAGS=-DPB_ENABLE_MALLOC 1" ] else []);

`lib.poptionals` says attribute `poptionals` is missing. Can I use `lib.lists.optional` (since there's only one element) instead?
