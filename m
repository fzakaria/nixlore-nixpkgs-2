From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Wed, 11 Oct 2023 14:02:56 +0000
Message-ID: <257473.rc1355063822@nixpkgs.nixlore.dev>
In-Reply-To: <257473.rc1354912899@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.rc1354912899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1355063822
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

aarch64-darwin build works for me. 
I don't have access to a x86_64-darwin to test it, but looks like the build is broken on x86_64-darwin, even if we remove the test. At least is my impression given the error:
```
The current machine does not support all of the following CPU features that are required by the image: [CX8, CMOV, FXSR, MMX, SSE, SSE2, SSE3, SSSE3, SSE4_1, SSE4_2, POPCNT, LZCNT, AVX, AVX2, BMI1, BMI2, FMA].
Please rebuild the executable with an appropriate setting of the -march option.
```
