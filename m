From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imv: install .desktop file
Date: Sun, 13 Jun 2021 16:10:16 +0000
Message-ID: <126762.rc650546445@nixpkgs.nixlore.dev>
In-Reply-To: <126762.patch.945c021476da@nixpkgs.nixlore.dev>
References: <126762@nixpkgs.nixlore.dev> <126762.patch.945c021476da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126762#discussion_r650546445
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
> @@ -90,6 +90,11 @@ stdenv.mkDerivation rec {
>    ] ++ windowSystems."${withWindowSystem}"
>      ++ builtins.map (b: backends."${b}") withBackends;
>  
> +  postInstall = ''
> +    mkdir -p $out/share/applications
> +    cp ../files/imv.desktop $out/share/applications/

```suggestion
    # fix the executable path and install the desktop item
    substituteInPlace ../files/imv.desktop --replace "imv %F" "$out/bin/imv %F"
    install -Dm644 ../files/imv.desktop $out/share/applications/
```
It's better to use a store path to make sure the result is pure.
