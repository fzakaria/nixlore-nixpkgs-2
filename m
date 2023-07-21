From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Fri, 21 Jul 2023 12:37:52 +0000
Message-ID: <239198.rc1270629356@nixpkgs.nixlore.dev>
In-Reply-To: <239198.r1541079800@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev> <239198.r1541079800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#discussion_r1270629356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -28,6 +28,26 @@ let
> [...]
> +      shopt -s globstar
> +      for f in apps/** core/** dist/** resources/** themes/**; do
> +        if [ -f "$f" ]; then
> +          case "$f" in
> +          *.css | *.js | *.json | *.svg | *.ico | *.txt | *.md | *.xml | *.html | *.ttf | *.otf | *.eot)
> +            mkdir -p "$compressed/''${f%/*}"
> +            zopfli --gzip -c "$f" > "$compressed/$f.gz"
> +            brotli --best --keep --output="$compressed/$f.br" "$f"

both command support putting the file next to the existing file. please see https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/gitea/default.nix#L76-L79
