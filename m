From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Wed, 27 Sep 2023 08:37:38 +0000
Message-ID: <257473.rc1338262988@nixpkgs.nixlore.dev>
In-Reply-To: <257473.rc1337544719@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.rc1337544719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1338262988
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/babashka/wrapped.nix b/pkgs/development/interpreters/babashka/wrapped.nix
> @@ -16,26 +18,42 @@
> [...]
> +    owner = "babashka";
> +    repo = "babashka";
> +    rev = "v${version}";
> +    hash = "sha256-xwc+IjaMUPPWxFf0oKOkB+ixgZ9sXfci1rioX050e6o=";
> +    fetchSubmodules = true;
> +  };
> +
> +  clojureToolsVersion = lib.removeSuffix "\n" (builtins.readFile "${src}/deps.clj/resources/DEPS_CLJ_RELEASED_VERSION");

Interesting! What in particular about this expression is causing this and where could I read up on IFD?
