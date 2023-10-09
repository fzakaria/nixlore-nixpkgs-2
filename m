From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Mon, 09 Oct 2023 20:54:11 +0000
Message-ID: <257473.rc1350779244@nixpkgs.nixlore.dev>
In-Reply-To: <257473.rc1337544719@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.rc1337544719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1350779244
X-GitHub-Login: SuperSandro2000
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

You are trying to read a file into nix code that is from a fixed output derivation.

https://nixos.wiki/wiki/Import_From_Derivation
