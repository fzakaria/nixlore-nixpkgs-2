From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] graalvm-{8,11}-ce: reduce closure sizes on Linux for packages that builds on it
Date: Sat, 02 Oct 2021 15:48:31 +0000
Message-ID: <140287.rc720694746@nixpkgs.nixlore.dev>
In-Reply-To: <140287.patch.d672332c2637@nixpkgs.nixlore.dev>
References: <140287@nixpkgs.nixlore.dev> <140287.patch.d672332c2637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140287#discussion_r720694746
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
> @@ -25,7 +25,18 @@ stdenv.mkDerivation rec {
> [...]
>      runHook preBuild
>  
> -    bash ./graalvm/native-unix-compile.sh
> +    # https://github.com/clojure-lsp/clojure-lsp/blob/2021.09.30-15.28.01/graalvm/native-unix-compile.sh#L19-L24
> +    args=("-jar" "$CLOJURE_LSP_JAR"
> +          "-H:CLibraryPath=${graalvm11-ce.lib}/lib"
> +          # Required to build babashka on darwin. Do not remove.
> +          "${lib.optionalString stdenv.isDarwin "-H:-CheckToolchain"}"

clojure-lsp already has this flag built-in on its graal config, so I don't think we need these lines, right?
https://github.com/clojure-lsp/clojure-lsp/blob/master/resources/META-INF/native-image/clojure-lsp/clojure-lsp/native-image.properties#L6
