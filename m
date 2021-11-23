From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGraalvmNativeImage: init
Date: Tue, 23 Nov 2021 23:34:43 +0000
Message-ID: <147136.rc755586616@nixpkgs.nixlore.dev>
In-Reply-To: <147136.rc755569270@nixpkgs.nixlore.dev>
References: <147136@nixpkgs.nixlore.dev> <147136.rc755569270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147136#discussion_r755586616
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
> @@ -16,48 +16,22 @@ stdenv.mkDerivation rec {
> [...]
> -
> -    install -Dm755 ./clojure-lsp $out/bin/clojure-lsp
> -
> -    runHook postInstall
> -  '';
> +  extraNativeImageBuildArgs = [
> +    "-H:CLibraryPath=${DTLV_LIB_EXTRACT_DIR}"
> +    "--no-fallback"

yeah, I think so, is just that the fallback image is a executable that just run the jar with java 🤷🏻 , but it's still valid indeed
