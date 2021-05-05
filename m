From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Wed, 05 May 2021 17:22:29 +0000
Message-ID: <121583.rc626758376@nixpkgs.nixlore.dev>
In-Reply-To: <121583.r651618869@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev> <121583.r651618869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r626758376
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
> @@ -21,14 +21,30 @@ function get_vsixpkg() {
> [...]
> -    # Calculate the SHA
> -    SHA=$(nix-hash --flat --base32 --type sha256 "$EXTTMP/$N.zip")
> +        # Quietly but delicately curl down the file, blowing up at the first sign of trouble.
> +        curl --silent --show-error --fail -X GET -o "$EXTTMP/$N.zip" "$URL_VSIX"
> +        # Unpack the file we need to stdout then pull out the version
> +        VER=$(jq -r '.version' <(unzip -qc "$EXTTMP/$N.zip" "extension/package.json"))
> +        # Calculate the SHA
> +        SHA=$(nix-hash --flat --base32 --type sha256 "$EXTTMP/$N.zip")

remove:
```
SHA=$(nix-hash --flat --base32 --type sha256 "$EXTTMP/$N.zip")
```
