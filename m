From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Fri, 19 Aug 2022 21:10:18 +0000
Message-ID: <184395.rc950559631@nixpkgs.nixlore.dev>
In-Reply-To: <184395.patch.633d5cb10fba@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev> <184395.patch.633d5cb10fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#discussion_r950559631
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -236,13 +246,25 @@ let
> [...]
> -        sed -i 's@-lprotobuf@-l:libprotobuf.a@' ../output/external/org_tensorflow/third_party/systemlibs/protobuf.BUILD
> -        sed -i 's@-lprotoc@-l:libprotoc.a@' ../output/external/org_tensorflow/third_party/systemlibs/protobuf.BUILD
>          substituteInPlace ../output/external/org_tensorflow/tensorflow/compiler/xla/python/pprof_profile_builder.cc \
>            --replace "status.message()" "std::string{status.message()}"
> +        substituteInPlace ../output/external/rules_cc/cc/private/toolchain/osx_cc_wrapper.sh.tpl \
> +          --replace "/usr/bin/install_name_tool" "${cctools}/bin/install_name_tool"
> +        substituteInPlace ../output/external/rules_cc/cc/private/toolchain/unix_cc_configure.bzl \
> +          --replace "/usr/bin/libtool" "${cctools}/bin/libtool"

This broke `jaxlib` on non-Darwin because `cctools` is Darwin-specific.

https://github.com/NixOS/nixpkgs/blob/4dc0fce489d180acb37a52f6569068175b9a7954/pkgs/os-specific/darwin/cctools/port.nix#L100
