From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcetrail: fix
Date: Fri, 25 Jun 2021 12:53:57 +0000
Message-ID: <128054.rc658740796@nixpkgs.nixlore.dev>
In-Reply-To: <128054.rc658557582@nixpkgs.nixlore.dev>
References: <128054@nixpkgs.nixlore.dev> <128054.rc658557582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128054#discussion_r658740796
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/default.nix b/pkgs/development/tools/sourcetrail/default.nix
> @@ -120,7 +120,7 @@ in stdenv.mkDerivation rec {
>  
>      # Sourcetrail attempts to copy clang headers from the LLVM store path
>      substituteInPlace CMakeLists.txt \
> -      --replace "\''${LLVM_BINARY_DIR}" '${llvmPackages.clang-unwrapped}'
> +      --replace "\''${LLVM_BINARY_DIR}" '${llvmPackages.clang-unwrapped.lib}'

I would have done that to start with if I knew it worked.
