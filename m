From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnomeExtensions: improve update script
Date: Thu, 21 Apr 2022 19:25:18 +0000
Message-ID: <168981.rc855526002@nixpkgs.nixlore.dev>
In-Reply-To: <168981.patch.d4268e79530b@nixpkgs.nixlore.dev>
References: <168981@nixpkgs.nixlore.dev> <168981.patch.d4268e79530b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168981#discussion_r855526002
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -48,28 +51,35 @@ def fetch_extension_data(uuid: str, version: str) -> Tuple[str, str]:
> [...]
> +    )
> +
> +    # Get hash from nix-prefetch-url output
> +    hash = process.stdout.strip()
> +
> +    # Get metadata.json from nix store
> +    path = nix_store_pattern.search(process.stderr).group(0)
> +    with open(os.path.join(path, "metadata.json"), "r") as out:

```suggestion
    path = Path(nix_store_pattern.search(process.stderr).group(0))
    with open(path / "metadata.json", "r") as out:
```
