From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 10 Jul 2023 20:25:39 +0000
Message-ID: <217428.rc1258880489@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1258880489
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/bintools.nix b/pkgs/development/compilers/emscripten/bintools.nix
> @@ -0,0 +1,66 @@
> [...]
> +}:
> +
> +let
> +  stdenv = stdenvNoCC;
> +  targetPrefix = "${wasmArch}-emscripten-";
> +  llvm = emscripten.llvmEnv;
> +
> +unwrapped = stdenv.mkDerivation {

wrong indentation,  run `git diff --name-only HEAD~ --diff-filter=A | grep "\.nix" | xargs nixpkgs-fmt` to format added files only
