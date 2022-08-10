From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Wed, 10 Aug 2022 02:30:33 +0000
Message-ID: <184395.rc941952498@nixpkgs.nixlore.dev>
In-Reply-To: <184395.rc937240348@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev> <184395.rc937240348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#discussion_r941952498
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -236,13 +238,25 @@ let
> [...]
> +        substituteInPlace ../output/external/rules_cc/cc/private/toolchain/osx_cc_wrapper.sh.tpl \
> +          --replace "/usr/bin/install_name_tool" "${cctools}/bin/install_name_tool"
> +      '' + (if stdenv.cc.isGNU then ''
> +        sed -i 's@-lprotobuf@-l:libprotobuf.a@' ../output/external/org_tensorflow/third_party/systemlibs/protobuf.BUILD
> +        sed -i 's@-lprotoc@-l:libprotoc.a@' ../output/external/org_tensorflow/third_party/systemlibs/protobuf.BUILD
> +      '' else if stdenv.cc.isClang then ''
> +        sed -i 's@-lprotobuf@${pkgs.protobuf}/lib/libprotobuf.a@' ../output/external/org_tensorflow/third_party/systemlibs/protobuf.BUILD
> +        sed -i 's@-lprotoc@${pkgs.protobuf}/lib/libprotoc.a@' ../output/external/org_tensorflow/third_party/systemlibs/protobuf.BUILD

This is subtle enough that I think it may deserve a comment, but I don't think it's necessarily a blocker for getting this merged.
