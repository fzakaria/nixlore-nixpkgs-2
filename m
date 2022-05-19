From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nbb: init at 0.5.103
Date: Thu, 19 May 2022 20:00:12 +0000
Message-ID: <173452.rc877483734@nixpkgs.nixlore.dev>
In-Reply-To: <173452.rc877372213@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev> <173452.rc877372213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452#discussion_r877483734
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    export DEPS_CLJ_TOOLS_VERSION=${clojure.version}
> +    mkdir -p .gitlibs
> +    mkdir -p .cpcache
> +    export GITLIBS=.gitlibs
> +    export CLJ_CACHE=.cpcache
> +
> +    mkdir -pv $out/lib/node_modules/nbb
> +    bb release

?
where's the line? I don't know what you're talking about. -j ?
And, the current code was slightly modified. (The buildPhase has been slightly changed to enable loading of node packages connected to node_path. i'll commit that.)
.
However, I have one question. I want to give NODE_PATH as a prefix when makeWrapper in installPhase in advance. Is there a way to get all the NODE_PATHs installed in the system at once?

(I'm not know about this method because I only use node2nix, but I want to make all packages like Nixpkgs basic nodePackages.(...) installed in the system available for import.

                    makeWrapper '${pkgs.nodejs}/bin/node' "$out/bin/nbb" \
                    --prefix NODE_PATH : ${NODE_PATH} \ <-- how to reference (installed all nodePackages as nix?
                    --add-flags "$out/lib/nbb_main.js"
