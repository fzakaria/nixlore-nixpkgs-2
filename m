From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Thu, 20 Apr 2023 13:35:47 +0000
Message-ID: <227145.rc1172602477@nixpkgs.nixlore.dev>
In-Reply-To: <227145.rc1171886095@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev> <227145.rc1171886095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#discussion_r1172602477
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

After a bit more thinking, I think that the right thing to do is more to correct those paths by substituting `tensorflow_org` with `xla`. This is what I have done in the last update.
It does not break the compilation.
