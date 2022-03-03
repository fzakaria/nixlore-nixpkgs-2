From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] invidious: unstable-2021-11-08 -> unstable-2022-03-16
Date: Thu, 03 Mar 2022 18:24:47 +0000
Message-ID: <150898.rc818945958@nixpkgs.nixlore.dev>
In-Reply-To: <150898.patch.a4811f1fa3bb@nixpkgs.nixlore.dev>
References: <150898@nixpkgs.nixlore.dev> <150898.patch.a4811f1fa3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150898#discussion_r818945958
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/update.sh b/pkgs/servers/invidious/update.sh
> @@ -16,8 +18,12 @@ info() {
> [...]
> -old_rev=$(nix-instantiate --eval --strict --json -A "$pkg.src.rev" | jq -r)
> -old_version=$(nix-instantiate --eval --strict --json -A "$pkg.version" | jq -r)
> +json_set() {
> +    jq --arg x "$2" "$1 = \$x" < 'versions.json' | sponge 'versions.json'
> +}
> +
> +old_rev=$(nix-instantiate --eval --strict --json -A "$pkg.src.rev" '../../..' | jq -r)
> +old_version=$(nix-instantiate --eval --strict --json -A "$pkg.version" '../../..' | jq -r)

You can read the `versions.json` file here directly
