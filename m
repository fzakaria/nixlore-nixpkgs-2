From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Wed, 03 May 2023 22:25:56 +0000
Message-ID: <229551.rc1184357912@nixpkgs.nixlore.dev>
In-Reply-To: <229551.patch.d5ee2c96ec7d@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev> <229551.patch.d5ee2c96ec7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#discussion_r1184357912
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

Just curious, should we add the `NIXOS_OZONE_WL` flags to the wrapper here, like is commonly done for other electron packages?

I haven't tested it yet so it's possible it won't work (sometimes apps steal the command line flags or have other problems with it though)
