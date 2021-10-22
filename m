From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hadoop: package rewrite and module improvements
Date: Fri, 22 Oct 2021 11:26:56 +0000
Message-ID: <141143.rc734457102@nixpkgs.nixlore.dev>
In-Reply-To: <141143.patch.bf845918d2be@nixpkgs.nixlore.dev>
References: <141143@nixpkgs.nixlore.dev> <141143.patch.bf845918d2be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141143#discussion_r734457102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -1,180 +1,95 @@
> [...]
> +    # TODO: Package and add Intel Storage Acceleration Library
> +    nativeLibs = [ stdenv.cc.cc.lib protobuf3_7 zlib snappy ];
> +    libPatches = ''
> +      ln -s ${cyrus_sasl.out}/lib/libsasl2.so $out/lib/${untarDir}/lib/native/libsasl2.so.2
> +      ln -s ${openssl.out}/lib/libcrypto.so $out/lib/${untarDir}/lib/native/
> +      ln -s ${zlib.out}/lib/libz.so.1 $out/lib/${untarDir}/lib/native/
> +      ln -s ${zstd.out}/lib/libzstd.so.1 $out/lib/${untarDir}/lib/native/
> +      ln -s ${bzip2.out}/lib/libbz2.so.1 $out/lib/${untarDir}/lib/native/

Please use lib.getLib
