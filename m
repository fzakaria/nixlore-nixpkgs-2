From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Wed, 05 May 2021 17:21:50 +0000
Message-ID: <121583.rc626757853@nixpkgs.nixlore.dev>
In-Reply-To: <121583.r651618869@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev> <121583.r651618869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r626757853
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
> @@ -21,14 +21,30 @@ function get_vsixpkg() {
> [...]
> +        # Download the meta information (in JSON) of the latest package
> +        # Follow redirections
> +        curl --silent --show-error --fail -X GET -o "$EXTTMP/$N_META" "$URL_META"
> +        VER="$(jq -r ".version" "$N_META")"
> +        URL_VSIX="https://open-vsx.org/api/$1/$2/$VER/file/$N-$VER.vsix"
> +        curl --silent --show-error --fail -X GET -L -o "$EXTTMP/$N.zip" "$URL_VSIX"
> +        SHA=$(nix-hash --flat --base32 --type sha256 "$EXTTMP/$N.zip")
> +    fi

``
SHA=$(nix-hash --flat --base32 --type sha256 "$EXTTMP/$N.zip")
``
Is duplicated on both cases. Add/Move it to here.
