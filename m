From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Fri, 23 Jul 2021 19:12:38 +0000
Message-ID: <103560.rc675812282@nixpkgs.nixlore.dev>
In-Reply-To: <103560.rc675707057@nixpkgs.nixlore.dev>
References: <103560@nixpkgs.nixlore.dev> <103560.rc675707057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560#discussion_r675812282
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/clojupyter/update.sh b/pkgs/applications/editors/jupyter-kernels/clojupyter/update.sh
> @@ -0,0 +1,16 @@
> +#! /bin/sh
> +
> +### To update clj2nix
> +# $ nix-prefetch-github hlolli clj2nix
> +
> +nix-shell  --run "clj2nix deps.edn deps.nix" -E '
> +with import <nixpkgs> { };

~~I think the idea is smth like `../../../../default.nix`, instead of `<nixpkgs>`. The reason I left `<nixpkgs>` was, that the script could be called from another working dir, and I didn't want to mess with bash-isms to get the script directory.~~

**EDIT** Actually scratch that first point, the script has a dependency on its WD anyway, for finding `deps.edn` and `deps.nix`.

Also, I thought building the updater from whatever `<nixpkgs>` is current, may even be more appropriate, than building the current system to build the updater in this case. The intended audience for this script are only devs, hacking on nixpkgs.

OTOH, I only hacked this up as a proposal. No qualms about having it another way. I was actually thinking, that `clj2nix` should probably be packaged with nixpkgs, if we were to do this approach.
