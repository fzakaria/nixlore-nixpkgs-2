From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nodejs: fix cross-compilation from aarch64-linux to x86_64-linux
Date: Sun, 16 Jul 2023 23:02:41 +0000
Message-ID: <238377.rc1264760224@nixpkgs.nixlore.dev>
In-Reply-To: <238377.patch.65ff987f8020@nixpkgs.nixlore.dev>
References: <238377@nixpkgs.nixlore.dev> <238377.patch.65ff987f8020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238377#discussion_r1264760224
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -50,9 +52,10 @@ let
>  
>      CC_host = "cc";
>      CXX_host = "c++";
> -    depsBuildBuild = [ buildPackages.stdenv.cc openssl libuv zlib ];
> +    depsBuildBuild = [ buildPackages.stdenv.cc openssl libuv zlib icu ];
>  
>      buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ApplicationServices ]
> +      ++ lib.optional isCross runtimeShellPackage # for patchShebangs

Actually one more comment too: is this just meant to be `bash` and if it is needed at runtime, shouldn't it just be unconditionally added instead of only added for cross?
