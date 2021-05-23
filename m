From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sun, 23 May 2021 15:50:11 +0000
Message-ID: <121583.rc637565672@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r637565672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/nix-prefetch-openvsx/nix-prefetch-openvsx b/pkgs/misc/vscode-extensions/nix-prefetch-openvsx/nix-prefetch-openvsx
> @@ -0,0 +1,97 @@
> [...]
> +fi
> +
> +URL_VSIX="https://open-vsx.org/api/$PUBLISHER/$NAME/$VER/file/$N-$VER.vsix"
> +curl --silent --show-error -X GET -L -o "$EXTTMP/$N.zip" "$URL_VSIX"
> +SHA=$(nix-hash --flat --base32 --type sha256 "$EXTTMP/$N.zip")
> +
> +
> +rm -Rf "$EXTTMP"

```suggestion
rm -rf "$EXTTMP"
```
