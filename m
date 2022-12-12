From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine, winetricks: add updateScript
Date: Mon, 12 Dec 2022 10:33:46 +0000
Message-ID: <201917.rc1045655060@nixpkgs.nixlore.dev>
In-Reply-To: <201917.rc1033036753@nixpkgs.nixlore.dev>
References: <201917@nixpkgs.nixlore.dev> <201917.rc1033036753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201917#discussion_r1045655060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/update-lib.sh b/pkgs/applications/emulators/wine/update-lib.sh
> @@ -0,0 +1,50 @@
> [...]
> +get_latest_lib_version() {
> +    curl -s "$wine_url_base/$1/" | rg -o 'href="[0-9.]*/"' | sed 's_^href="\(.*\)/"_\1_' | sort --reverse --version-sort -u | head -n 1
> +}
> +
> +to_sri() {
> +    nix --extra-experimental-features nix-command hash to-sri --type sha256 "$1"
> +}
> +

nix-prefetch-url is converting it to none sri but thats fine. We don't need to complicate things. Either is fine, it does not really matter.
