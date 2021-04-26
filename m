From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openboard: init at 1.6.1
Date: Mon, 26 Apr 2021 08:33:44 +0000
Message-ID: <120701.rc620083947@nixpkgs.nixlore.dev>
In-Reply-To: <120701.patch.8a41a6077344@nixpkgs.nixlore.dev>
References: <120701@nixpkgs.nixlore.dev> <120701.patch.8a41a6077344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120701#discussion_r620083947
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/openboard/default.nix b/pkgs/applications/graphics/openboard/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +    # Replicated release_scripts/linux/package.sh
> +    mkdir -p $out/opt/openboard/i18n
> +    cp -R resources/customizations build/linux/release/product/* $out/opt/openboard/
> +    cp resources/i18n/*.qm $out/opt/openboard/i18n/
> +    install -m644 resources/linux/openboard-ubz.xml $out/opt/openboard/etc/
> +    install -Dm644 resources/images/OpenBoard.png $out/share/icons/hicolor/64x64/apps/OpenBoard.png
> +
> +    runHook postBuild

```suggestion
    runHook postInstall
```
