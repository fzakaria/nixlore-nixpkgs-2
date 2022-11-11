From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] google-cloud-cpp: 1.38.0 -> 2.4.0
Date: Fri, 11 Nov 2022 00:03:14 +0000
Message-ID: <198469.rc1019717055@nixpkgs.nixlore.dev>
In-Reply-To: <198469.patch.a05f2f20537e@nixpkgs.nixlore.dev>
References: <198469@nixpkgs.nixlore.dev> <198469.patch.a05f2f20537e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198469#discussion_r1019717055
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -54,22 +54,26 @@ stdenv.mkDerivation rec {
> [...]
> -    "-D_gRPC_PROTOBUF_PROTOC_EXECUTABLE=${buildPackages.protobuf}/bin/protoc"
> -  ] ++ lib.optionals ((stdenv.hostPlatform.useLLVM or false) && lib.versionOlder stdenv.cc.cc.version "11.0") [
> -    # Needs to be compiled with -std=c++11 for clang < 11. Interestingly this is
> -    # only an issue with the useLLVM stdenv, not the darwin stdenv…
> -    # https://github.com/grpc/grpc/issues/26473#issuecomment-860885484
> -    "-DCMAKE_CXX_STANDARD=11"
> -  ];
> +  cmakeFlags =

This change looks unintentional for the commit description.
