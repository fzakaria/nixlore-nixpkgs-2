From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] graalvm: fix graalvm dependencies compilation on darwin
Date: Wed, 23 Jun 2021 13:24:52 +0000
Message-ID: <127882.rc657095717@nixpkgs.nixlore.dev>
In-Reply-To: <127882.patch.b19285d9f6ee@nixpkgs.nixlore.dev>
References: <127882@nixpkgs.nixlore.dev> <127882.patch.b19285d9f6ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127882#discussion_r657095717
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
> @@ -18,13 +18,23 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [ graalvm11-ce ];
>  
>    buildPhase = with lib; ''
>      runHook preBuild
>  
> -    bash ./graalvm/native-unix-compile.sh
> +    # https://github.com/clojure-lsp/clojure-lsp/blob/f3f975cd8c51fce74ffabee2678183a68791d450/graalvm/native-unix-compile.sh
> +    args=("-jar" "$CLOJURE_LSP_JAR"

Hum, not sure it's a good idea bring all graalvm args to here, could you just create a patch to add the liboptoonal on the .sh script?
