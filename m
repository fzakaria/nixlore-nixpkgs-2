From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grapejuice: 4.10.2 -> 5.1.1
Date: Sun, 05 Jun 2022 15:35:36 +0000
Message-ID: <176384.rc889705159@nixpkgs.nixlore.dev>
In-Reply-To: <176384.patch.8974c1ced3f6@nixpkgs.nixlore.dev>
References: <176384@nixpkgs.nixlore.dev> <176384.patch.8974c1ced3f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176384#discussion_r889705159
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/grapejuice/default.nix b/pkgs/games/grapejuice/default.nix
> @@ -71,13 +76,37 @@ python3Packages.buildPythonApplication rec  {
> [...]
> +    substituteInPlace src/grapejuice_common/paths.py \
> +      --replace 'return local_share() / "locale"' 'return Path("${placeholder "out"}/share/locale")'
> +
> +    substituteInPlace src/grapejuice_common/features/settings.py \
> +      --replace 'k_default_wine_home: "",' 'k_default_wine_home: "${wineWowPackages.stable}",'
>    '';
>  
> +

```suggestion
```
