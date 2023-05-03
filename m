From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Wed, 03 May 2023 22:41:27 +0000
Message-ID: <229551.rc1184373611@nixpkgs.nixlore.dev>
In-Reply-To: <229551.rc1184357912@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev> <229551.rc1184357912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#discussion_r1184373611
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2modman/default.nix b/pkgs/games/r2modman/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  # Disable bundling into a tar archive.
> +  doDist = false;
> +
> +  postInstall = ''
> +    makeWrapper "${electron}/bin/electron" "$out/bin/${execName}" \
> +      --inherit-argv0 \
> +      --add-flags "$out/libexec/r2modman/deps/r2modman/dist/electron/UnPackaged"

It makes electron enable experimental wayland support when the `NIXOS_OZONE_WL` environment variable is specified. See `teams-for-linux` or `element-desktop` or even like `spotify` and stuff to see how it's added
