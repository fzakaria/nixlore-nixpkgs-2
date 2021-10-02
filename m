From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] graalvm-{8,11}-ce: reduce closure sizes on Linux for packages that builds on it
Date: Sat, 02 Oct 2021 16:02:17 +0000
Message-ID: <140287.rc720696370@nixpkgs.nixlore.dev>
In-Reply-To: <140287.rc720694746@nixpkgs.nixlore.dev>
References: <140287@nixpkgs.nixlore.dev> <140287.rc720694746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140287#discussion_r720696370
X-GitHub-Login: thiagokokada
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

Removed at commit d672332 and still working:

Result of `nixpkgs-review pr 140287` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- babashka
- clj-kondo
- clojure-lsp
- graalvm11-ce
- neil
- vscode-extensions.betterthantomorrow.calva
- zprint
