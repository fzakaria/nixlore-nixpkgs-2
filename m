From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Fri, 13 Aug 2021 13:38:17 +0000
Message-ID: <103560.rc688521048@nixpkgs.nixlore.dev>
In-Reply-To: <103560.rc675597046@nixpkgs.nixlore.dev>
References: <103560@nixpkgs.nixlore.dev> <103560.rc675597046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560#discussion_r688521048
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix b/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +# $(nix-build -E 'with import <nixpkgs> {}; jupyter.override { definitions = { clojure = clojupyter.definition; }; }')/bin/jupyter-notebook
> +
> +let
> +  cljdeps = import ./deps.nix { inherit pkgs; };
> +  classp  = cljdeps.makeClasspaths {};
> +
> +  shellScript = writeShellScript "clojupyter" ''
> +    ${jre}/bin/java -cp ${classp} clojupyter.kernel.core $*

FWIW, it's used in makeWrapper https://github.com/NixOS/nixpkgs/blob/5fc7992364b278e2aa93914a6adccffefcf2ed67/pkgs/build-support/setup-hooks/make-wrapper.sh#L109 as well as many nix packages https://github.com/NixOS/nixpkgs/search?l=Shell&p=3&q=exec

Also note that it couldn't be a separate binary by its very nature, and it's in every shell since bourne shell .. https://www.cs.ait.ac.th/~on/O/oreilly/unix/upt/ch45_07.htm

But it's also a tiny optimization, probably not even worth the original feedback.
