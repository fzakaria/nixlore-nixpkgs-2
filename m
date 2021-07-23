From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Fri, 23 Jul 2021 14:13:15 +0000
Message-ID: <103560.rc675597046@nixpkgs.nixlore.dev>
In-Reply-To: <103560.patch.fc4d8d7c6424@nixpkgs.nixlore.dev>
References: <103560@nixpkgs.nixlore.dev> <103560.patch.fc4d8d7c6424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560#discussion_r675597046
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

Could we get rid of that wrapper, by just inlining the java invokation into the definition argv? Doesn't seem like this is used elsewhere ...
