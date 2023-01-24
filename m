From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 20:03:08 +0000
Message-ID: <212328.rc1085862300@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085843613@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085843613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085862300
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/default.nix b/pkgs/development/libraries/flutter-engine/default.nix
> @@ -0,0 +1,283 @@
> [...]
> +            chmod +x $out/src/build/linux/sysroot_ld_path.sh
> +            sed -i '1 s|^.*$|#!${gnumake}/bin/make -f|' $out/src/third_party/harfbuzz/src/update-unicode-tables.make
> +            mkdir -p $out/src/build/linux/debian_sid_${toolchainArch}-sysroot
> +            tar -xf $toolchain -C $out/src/build/linux/debian_sid_${toolchainArch}-sysroot
> +            cd $out
> +            mkdir -p $out/src/third_party/dart/.dart_tool
> +            cp -r --no-preserve=ownership,mode $dartPackageConfig $out/src/third_party/dart/.dart_tool/package_config.json
> +            python3 $out/src/third_party/dart/tools/generate_package_config.py

Done
