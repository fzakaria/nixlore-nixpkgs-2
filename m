From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Fri, 13 Aug 2021 11:49:28 +0000
Message-ID: <103560.rc688453577@nixpkgs.nixlore.dev>
In-Reply-To: <103560.rc675707057@nixpkgs.nixlore.dev>
References: <103560@nixpkgs.nixlore.dev> <103560.rc675707057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560#discussion_r688453577
X-GitHub-Login: thomasjm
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

I just changed it to a relative path and confirmed it works, although I tend to agree with @bendlas that it makes more sense to use `<nixpkgs>` since this update script is only for maintainers, and this relative path makes it more fragile to moving the file around etc.

Either way, this PR is ready for another look!
