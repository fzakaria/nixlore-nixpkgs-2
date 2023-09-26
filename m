From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Tue, 26 Sep 2023 18:45:54 +0000
Message-ID: <257473.rc1337642619@nixpkgs.nixlore.dev>
In-Reply-To: <257473.patch.9e2ee4c84610@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.patch.9e2ee4c84610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1337642619
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/babashka/wrapped.nix b/pkgs/development/interpreters/babashka/wrapped.nix
> @@ -44,5 +62,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>          --replace '"${unwrapped-bin}"' '"${rlwrap}/bin/rlwrap" "${unwrapped-bin}"'
>      '';
>  
> +  installCheckPhase = ''
> +    ${babashka-unwrapped.installCheckPhase}
> +    $out/bin/bb clojure --version | grep ${clojureToolsVersion}
> +  '';
> +

~I think it would be better to extend the tests, to make sure that the wrapper behavior is still the same~
UPDATE: the original version looks good, I didn't notice the `babashka-unwrapped.installCheckPhase`

```suggestion
  installCheckPhase = 
    finalAttrs.installCheckPhase +
  ''
    ${babashka-unwrapped.installCheckPhase}
    $out/bin/bb clojure --version | grep ${clojureToolsVersion}
  '';
```
