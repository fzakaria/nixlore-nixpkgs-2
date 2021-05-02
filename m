From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Sun, 02 May 2021 08:17:14 +0000
Message-ID: <121391.rc624653409@nixpkgs.nixlore.dev>
In-Reply-To: <121391.rc624645489@nixpkgs.nixlore.dev>
References: <121391@nixpkgs.nixlore.dev> <121391.rc624645489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121391#discussion_r624653409
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/update-stackage.sh b/maintainers/scripts/haskell/update-stackage.sh
> @@ -0,0 +1,51 @@
> [...]
> +    -e '/ jailbreak-cabal /d' \
> +    -e '/ json-autotype/d' \
> +    -e '/ language-nix /d' \
> +    -e '/ shake /d' \
> +    -e '/ ShellCheck /d' \
> +    -e '/ stack /d' \
> +    -e '/ weeder /d' \
> +    < "${tmpfile}.new" > "${tmpfile}"

We should drop every one of these except the ones that are nixpkgs-related `jailbreak-cabal`, `cabal2nix`, ...
