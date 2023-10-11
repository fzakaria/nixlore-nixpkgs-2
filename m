From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Wed, 11 Oct 2023 16:04:01 +0000
Message-ID: <257473.rc1355308120@nixpkgs.nixlore.dev>
In-Reply-To: <257473.rc1354912899@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.rc1354912899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1355308120
X-GitHub-Login: DerGuteMoritz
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

Made a separate commit for that change - or would it be preferable to break it out into a separate PR even?
