From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Sun, 13 Mar 2022 17:48:11 +0000
Message-ID: <153275.rc825482096@nixpkgs.nixlore.dev>
In-Reply-To: <153275.patch.3beecc85069d@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev> <153275.patch.3beecc85069d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275#discussion_r825482096
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh b/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh
> @@ -1,12 +1,9 @@
> [...]
>          if [[ -f "${GDK_PIXBUF_MODULE_FILE-}" ]]; then
> -            if (( "$(cat "$loadersCache" | wc -l)" > "$(cat "$GDK_PIXBUF_MODULE_FILE" | wc -l)" )); then
> -                export GDK_PIXBUF_MODULE_FILE="$loadersCache"
> -            fi
> +            export GDK_PIXBUF_MODULE_FILE="$loadersCache":$GDK_PIXBUF_MODULE_FILE
>          else
>              export GDK_PIXBUF_MODULE_FILE="$loadersCache"
>          fi

This will clear the variable e.g. when `GDK_PIXBUF_MODULE_FILE` already contains multiple values. Just switch it to

```
addToSearchPath GDK_PIXBUF_MODULE_FILE "$loadersCache"
```
