From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sun, 23 May 2021 15:50:20 +0000
Message-ID: <121583.rc637565695@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r637565695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/nix-prefetch-openvsx/nix-prefetch-openvsx b/pkgs/misc/vscode-extensions/nix-prefetch-openvsx/nix-prefetch-openvsx
> @@ -0,0 +1,97 @@
> [...]
> +done
> +
> +N="$PUBLISHER.$NAME"
> +
> +EXTTMP=$(mktemp -d -t vscode_exts_XXXXXXXX)
> +URL_META="https://open-vsx.org/api/$PUBLISHER/$NAME/$VER"
> +N_META="${N}_meta.json"
> +curl --silent --show-error -X GET -o "$EXTTMP/$N_META" "$URL_META"

```suggestion
curl --silent --show-error -o "$EXTTMP/$N_META" "$URL_META"
```
