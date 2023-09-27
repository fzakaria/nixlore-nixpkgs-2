From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Wed, 27 Sep 2023 08:39:52 +0000
Message-ID: <257473.rc1338266450@nixpkgs.nixlore.dev>
In-Reply-To: <257473.rc1337650399@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.rc1337650399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1338266450
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/babashka/wrapped.nix b/pkgs/development/interpreters/babashka/wrapped.nix
> @@ -16,26 +18,42 @@
> [...]
> +
> +  clojureToolsVersion = lib.removeSuffix "\n" (builtins.readFile "${src}/deps.clj/resources/DEPS_CLJ_RELEASED_VERSION");
> +
> +  clojureTools = fetchzip {
> +    url = "https://github.com/clojure/brew-install/releases/download/${clojureToolsVersion}/clojure-tools.zip";
> +    hash = "sha256-Ps4fLSytyylK3zTs1JJfbVAyJUOdtdjWG417XsyMVxM=";
> +  };
> +

I think I'll switch this to using the `clojure` derivation instead (as suggested by https://github.com/NixOS/nixpkgs/pull/257473#issuecomment-1735958095), with the version overridden accordingly.
