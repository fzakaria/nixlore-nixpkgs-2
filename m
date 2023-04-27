From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-shell: 8.0.32 -> 8.0.33
Date: Thu, 27 Apr 2023 03:33:40 +0000
Message-ID: <226842.rc1178589246@nixpkgs.nixlore.dev>
In-Reply-To: <226842.rc1175709074@nixpkgs.nixlore.dev>
References: <226842@nixpkgs.nixlore.dev> <226842.rc1175709074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226842#discussion_r1178589246
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/default.nix b/pkgs/development/tools/mysql-shell/default.nix
> @@ -108,14 +106,10 @@ stdenv.mkDerivation rec {
>      "-DWITH_LZ4=system"
>      "-DWITH_ZLIB=system"
>      "-DWITH_PROTOBUF=${protobuf}"
> -    "-DHAVE_V8=1"
> -    "-DV8_INCLUDE_DIR=${v8}/include"
> -    "-DV8_LIB_DIR=${v8}/lib"
> +    "-DHAVE_V8=0" # V8 10.x required.

V8 is out of mantainance right now. Even mysql-shell is broken because of it. For me, it's not a trival thing to fix V8 errors or package new version of V8.
