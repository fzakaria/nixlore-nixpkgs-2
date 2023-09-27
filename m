From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Wed, 27 Sep 2023 08:41:31 +0000
Message-ID: <257473.rc1338269159@nixpkgs.nixlore.dev>
In-Reply-To: <257473.rc1337642619@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.rc1337642619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1338269159
X-GitHub-Login: DerGuteMoritz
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

Hmm I thought my embedding of `${babashka-unwrapped.installCheckPhase}` did exactly that? I agree that using `finalAttrs.installCheckPhase` would be cleaner and I'll switch to that. But in your suggestion you prepend that and *also* keep the `${babashka-unwrapped.installCheckPhase}` which probably wasn't intentional, was it?
