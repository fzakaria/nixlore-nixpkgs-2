From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.27.1 -> 0.28.1
Date: Sun, 16 Apr 2023 03:06:03 +0000
Message-ID: <226297.rc1167684937@nixpkgs.nixlore.dev>
In-Reply-To: <226297.r1386649958@nixpkgs.nixlore.dev>
References: <226297@nixpkgs.nixlore.dev> <226297.r1386649958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226297#discussion_r1167684937
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/update.sh b/pkgs/applications/terminal-emulators/kitty/update.sh
> @@ -0,0 +1,36 @@
> [...]
> +
> +if [ "$OLD_VERSION" = "$LATEST_VERSION" ]; then
> +  echo "kitty is already up-to-date at $OLD_VERSION"
> +  exit 0
> +fi
> +
> +HASH=$(nix-prefetch-url --quiet --unpack https://github.com/kovidgoyal/kitty/archive/refs/tags/${LATEST_TAG}.tar.gz)
> +HASH=$(nix hash to-sri --type sha256 "$HASH")

```suggestion
HASH=$(nix --experimental-features=nix-command hash to-sri --type sha256 "$HASH")
```
