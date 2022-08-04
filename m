From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Thu, 04 Aug 2022 02:04:15 +0000
Message-ID: <184395.rc937283137@nixpkgs.nixlore.dev>
In-Reply-To: <184395.rc937240348@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev> <184395.rc937240348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#discussion_r937283137
X-GitHub-Login: uri-canva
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

Both are using `pkgs.protobuf`, we pass `com_google_protobuf` in `TF_SYSTEM_LIBS` to configure the build to use protobuf libraries and headers from the system (https://github.com/tensorflow/tensorflow/blob/144d3dc0929569224728c7634ccd93c8a1bd3da9/third_party/repo.bzl#L66), by stubbing out the vendored build targets with targets that only set compiler and linker flags (https://github.com/tensorflow/tensorflow/blob/144d3dc0929569224728c7634ccd93c8a1bd3da9/third_party/systemlibs/protobuf.BUILD#L62-L78).

It's true that by hardcoding the path here it makes it impossible for hooks to affect it, compared to what we do for gcc, but hopefully it's ok.
