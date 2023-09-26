From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Tue, 26 Sep 2023 18:42:45 +0000
Message-ID: <257473.rc1337639679@nixpkgs.nixlore.dev>
In-Reply-To: <257473.patch.9e2ee4c84610@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.patch.9e2ee4c84610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1337639679
X-GitHub-Login: jlesquembre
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

DEPS_CLJ_RELEASED_VERSION is included in the source from babashka-unwrapped, we don't need to download babashka again, take a look to https://github.com/babashka/babashka/releases/download/v1.3.184/babashka-1.3.184-standalone.jar

We could add that file to the derivation outputs in babashka-unwrapped if needed.
