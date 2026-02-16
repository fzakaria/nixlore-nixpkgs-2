From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxgw-{wenkai{,-tc,-screen},neoxihei}: remove to be replaced by lxgw-fonts
Date: Mon, 16 Feb 2026 02:04:36 +0000
Message-ID: <471872.rc2810374415@nixpkgs.nixlore.dev>
In-Reply-To: <471872.patch.8e8f950a9d13@nixpkgs.nixlore.dev>
References: <471872@nixpkgs.nixlore.dev> <471872.patch.8e8f950a9d13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471872#discussion_r2810374415
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260216020436.ypBwD0ZqvElQDCByc9Vu8KYO3a18w8tEo-3BdpXvkhY@z>

> diff --git a/pkgs/data/fonts/lxgw-fonts/default.nix b/pkgs/data/fonts/lxgw-fonts/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +      format ? "ttf",
> +      ...
> +    }:
> +    stdenvNoCC.mkDerivation (
> +      {
> +        pname = "lxgw-${name}";
> +
> +        dontUnpack = if format == "ttf" then true else false;

```suggestion
        dontUnpack = format == "ttf";
```
