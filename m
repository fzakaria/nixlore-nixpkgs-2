From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Wed, 27 Sep 2023 09:43:15 +0000
Message-ID: <257473.rc1338348662@nixpkgs.nixlore.dev>
In-Reply-To: <257473.rc1337642619@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.rc1337642619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1338348662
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

ups, sorry, I missed the `${babashka-unwrapped.installCheckPhase}` part. Ignore my comment. 

In fact, I like more your approach of using  `${babashka-unwrapped.installCheckPhase}`, it makes clear that we are running the same tests again.  But as long as we run the same tests again, I don't have a strong preference on `babashka-unwrapped.installCheckPhase` vs `finalAttrs.installCheckPhase`, up to you.
