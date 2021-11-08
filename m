From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logisim-evolution: 3.5.0 -> 3.7.1
Date: Mon, 08 Nov 2021 14:10:59 +0000
Message-ID: <145056.rc744759393@nixpkgs.nixlore.dev>
In-Reply-To: <145056.patch.14580c7f4dea@nixpkgs.nixlore.dev>
References: <145056@nixpkgs.nixlore.dev> <145056.patch.14580c7f4dea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145056#discussion_r744759393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/logisim-evolution/default.nix b/pkgs/applications/science/logic/logisim-evolution/default.nix
> @@ -30,8 +30,12 @@ stdenv.mkDerivation rec {
> [...]
>      makeWrapper ${jre}/bin/java $out/bin/logisim-evolution --add-flags "-jar $src"
>  
> -    unzip $src resources/logisim/img/logisim-icon.svg
> -    install -D resources/logisim/img/logisim-icon.svg $out/share/pixmaps/logisim-evolution.svg
> +    # Create icons
> +    unzip $src "resources/logisim/img/*"
> +    for size in 16 32 48 128 256
> +    do

```suggestion
    for size in 16 32 48 128 256; do
```
nit
