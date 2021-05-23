From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sun, 23 May 2021 15:48:52 +0000
Message-ID: <121583.rc637565496@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r637565496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/nix-prefetch-vscode-mktplc/nix-prefetch-vscode-mktplc b/pkgs/misc/vscode-extensions/nix-prefetch-vscode-mktplc/nix-prefetch-vscode-mktplc
> @@ -0,0 +1,94 @@
> [...]
> +
> +# Create a tempdir for the extension download.
> +EXTTMP=$(mktemp -d -t vscode_exts_XXXXXXXX)
> +
> +URL="https://$PUBLISHER.gallery.vsassets.io/_apis/public/gallery/publisher/$PUBLISHER/extension/$NAME/$VER/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage"
> +
> +# Quietly but delicately curl down the file, blowing up at the first sign of trouble.
> +curl --silent --show-error --fail -X GET -o "$EXTTMP/$N.zip" "$URL"

```suggestion
curl --silent --show-error --fail -o "$EXTTMP/$N.zip" "$URL"
```
