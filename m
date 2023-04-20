From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Thu, 20 Apr 2023 05:44:13 +0000
Message-ID: <227145.rc1172105158@nixpkgs.nixlore.dev>
In-Reply-To: <227145.rc1171886095@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev> <227145.rc1171886095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#discussion_r1172105158
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -282,13 +282,7 @@ let
> [...]
>            --replace "/usr/bin/libtool" "${cctools}/bin/libtool"
> -      '' + (if stdenv.cc.isGNU then ''
> -        sed -i 's@-lprotobuf@-l:libprotobuf.a@' ../output/external/org_tensorflow/third_party/systemlibs/protobuf.BUILD
> -        sed -i 's@-lprotoc@-l:libprotoc.a@' ../output/external/org_tensorflow/third_party/systemlibs/protobuf.BUILD
> -      '' else if stdenv.cc.isClang then ''
> -        sed -i 's@-lprotobuf@${protobuf}/lib/libprotobuf.a@' ../output/external/org_tensorflow/third_party/systemlibs/protobuf.BUILD
> -        sed -i 's@-lprotoc@${protobuf}/lib/libprotoc.a@' ../output/external/org_tensorflow/third_party/systemlibs/protobuf.BUILD
> -      '' else throw "Unsupported stdenv.cc: ${stdenv.cc}");

When trying to build jaxlib from source I faced a build failure at the `preBuild` phase.
More precisely, linking the protobuf lib in `../output/external/org_tensorflow` was failing because this folder doesn't exist.
I removed this patch and it built successfully.

It seems to come from [this upstream commit](https://github.com/google/jax/commit/172a831219aa7d3524c0c8b5779dc29597a05810).
