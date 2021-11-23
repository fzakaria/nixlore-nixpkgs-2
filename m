From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGraalvmNativeImage: init
Date: Tue, 23 Nov 2021 15:45:33 +0000
Message-ID: <147136.rc755260896@nixpkgs.nixlore.dev>
In-Reply-To: <147136.patch.f1c16183c8c7@nixpkgs.nixlore.dev>
References: <147136@nixpkgs.nixlore.dev> <147136.patch.f1c16183c8c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147136#discussion_r755260896
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
> @@ -16,48 +16,23 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-k0mzibcLAspklCPE6f2qsUm9bwSvcJRgWecMBq7mpF0=";
>    };
>  
> -  GRAALVM_HOME = graalvm11-ce;
> -  CLOJURE_LSP_JAR = jar;
> -  CLOJURE_LSP_XMX = "-J-Xmx6g";
> +  # https://github.com/clojure-lsp/clojure-lsp/blob/2021.11.02-15.24.47/graalvm/native-unix-compile.sh#L18-L27
> +  DTLV_LIB_EXTRACT_DIR = "/tmp";

`extraNativeImageBuildArgs` doesn't expand shell variables, this is why I had to hardcode it to `/tmp` instead.
