From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiobookshelf: init at 2.2.15
Date: Sun, 29 Jan 2023 19:51:33 +0000
Message-ID: <213265.rc1090042109@nixpkgs.nixlore.dev>
In-Reply-To: <213265.rc1090002760@nixpkgs.nixlore.dev>
References: <213265@nixpkgs.nixlore.dev> <213265.rc1090002760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213265#discussion_r1090042109
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/audiobookshelf/generate.sh b/pkgs/servers/audiobookshelf/generate.sh
> @@ -0,0 +1,17 @@
> [...]
> +#! nix-shell -i bash -p nodePackages.node2nix -p prefetch-npm-deps
> +
> +src="$(nix-build . -A audiobookshelf.src --no-out-link)"
> +
> +cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1
> +
> +hash=$(prefetch-npm-deps "$src/client/package-lock.json")
> +echo "npmDepsHash = \"$hash\";" > test.txt

Nope, that was left over from debugging the sed command
