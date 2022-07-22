From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Fri, 22 Jul 2022 14:04:29 +0000
Message-ID: <181821.rc927686413@nixpkgs.nixlore.dev>
In-Reply-To: <181821.patch.893145f73eb9@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.patch.893145f73eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r927686413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nanopb/default.nix b/pkgs/development/libraries/nanopb/default.nix
> @@ -27,7 +28,7 @@ stdenv.mkDerivation rec {
>      "-DBUILD_SHARED_LIBS=ON" # generate $out/lib/libprotobuf-nanopb.so{.0,}
>      "-DBUILD_STATIC_LIBS=ON" # generate $out/lib/libprotobuf-nanopb.a
>      "-Dnanopb_PROTOC_PATH=${buildPackages.protobuf}/bin/protoc"
> -  ];
> +  ] ++ lib.lists.optional mallocBuild "-DCMAKE_C_FLAGS=-DPB_ENABLE_MALLOC 1";

```suggestion
  ] ++ lib.optional mallocBuild "-DCMAKE_C_FLAGS=-DPB_ENABLE_MALLOC 1";
```
