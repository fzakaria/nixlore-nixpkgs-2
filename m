From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnomeExtensions: improve update script
Date: Thu, 21 Apr 2022 19:33:43 +0000
Message-ID: <168981.rc855531540@nixpkgs.nixlore.dev>
In-Reply-To: <168981.patch.d4268e79530b@nixpkgs.nixlore.dev>
References: <168981@nixpkgs.nixlore.dev> <168981.patch.d4268e79530b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168981#discussion_r855531540
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -48,28 +51,35 @@ def fetch_extension_data(uuid: str, version: str) -> Tuple[str, str]:
> [...]
> -    ).stdout.strip()
> +    )
> +
> +    # Get hash from nix-prefetch-url output
> +    hash = process.stdout.strip()
> +
> +    # Get metadata.json from nix store
> +    path = nix_store_pattern.search(process.stderr).group(0)

The `stderr` is undocumented. Better use `--print-path`, which is [available since 1.11](https://github.com/NixOS/nix/commit/a3c4eb096456673b48f4fc35b76097d67e022141).
