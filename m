From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Fri, 13 Aug 2021 12:37:33 +0000
Message-ID: <103560.rc688480630@nixpkgs.nixlore.dev>
In-Reply-To: <103560.rc675597046@nixpkgs.nixlore.dev>
References: <103560@nixpkgs.nixlore.dev> <103560.rc675597046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560#discussion_r688480630
X-GitHub-Login: thomasjm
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

Right, as it says there, `exec` is a "special built-in utility" (i.e. of a shell). At least, when I type `which exec` into my shell (Zsh) it says `exec: shell built-in command`. I don't think I've ever seen an environment where it's an explicit binary, so it wouldn't be portable to rely on it here.
