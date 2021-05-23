From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sun, 23 May 2021 15:50:15 +0000
Message-ID: <121583.rc637565688@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r637565688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/nix-prefetch-openvsx/nix-prefetch-openvsx b/pkgs/misc/vscode-extensions/nix-prefetch-openvsx/nix-prefetch-openvsx
> @@ -0,0 +1,97 @@
> [...]
> +    if test $VER != "$VER_FETCHED"; then
> +        echo "Fetched version ($VER_FETCHED) does not match the specified version ($VER)" >&2
> +        exit 1
> +    fi
> +fi
> +
> +URL_VSIX="https://open-vsx.org/api/$PUBLISHER/$NAME/$VER/file/$N-$VER.vsix"
> +curl --silent --show-error -X GET -L -o "$EXTTMP/$N.zip" "$URL_VSIX"

```suggestion
curl --silent --show-error -L -o "$EXTTMP/$N.zip" "$URL_VSIX"
```
