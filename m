From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Wed, 11 Oct 2023 14:55:41 +0000
Message-ID: <257473.rc1355153558@nixpkgs.nixlore.dev>
In-Reply-To: <257473.rc1354912899@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.rc1354912899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1355153558
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/babashka/wrapped.nix b/pkgs/development/interpreters/babashka/wrapped.nix
> @@ -44,5 +43,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      '';
>  
> +  installCheckPhase = ''
> +    ${babashka-unwrapped.installCheckPhase}
> +    # Needed for Darwin compat, see https://github.com/borkdude/deps.clj/issues/114
> +    export CLJ_CONFIG="$TMP/.clojure"
> +    $out/bin/bb clojure --version | grep -wF '${clojureToolsBabashka.version}'
> +  '';

According to https://www.graalvm.org/latest/reference-manual/native-image/overview/BuildOptions/ , the `-march` option impacts the performance of the native executable. I agree that makes sense to add it to  `buildGraalvmNativeImage`, but I wouldn't add to all environments.

It could be interesting look at Babashka performance with different `march` values.
