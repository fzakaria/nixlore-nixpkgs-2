From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postman: add darwin packages
Date: Mon, 21 Mar 2022 21:23:01 +0000
Message-ID: <164697.rc831555026@nixpkgs.nixlore.dev>
In-Reply-To: <164697.patch.182e95644c34@nixpkgs.nixlore.dev>
References: <164697@nixpkgs.nixlore.dev> <164697.patch.182e95644c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164697#discussion_r831555026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/linux.nix b/pkgs/development/web/postman/linux.nix
> @@ -0,0 +1,135 @@
> [...]
> +    mkdir -p $out/bin
> +    ln -s $out/share/postman/postman $out/bin/postman
> +
> +    iconRootDir=$out/share/icons
> +    iconSizeDir=$out/share/icons/hicolor/128x128/apps
> +    mkdir -p $iconSizeDir
> +    ln -s $out/share/postman/resources/app/assets/icon.png $iconRootDir/postman.png
> +    ln -s $out/share/postman/resources/app/assets/icon.png $iconSizeDir/postman.png

```suggestion
    mkdir -p $out/share/icons/hicolor/128x128/apps
    ln -s $out/share/postman/resources/app/assets/icon.png $out/share/icons/postman.png
    ln -s $out/share/postman/resources/app/assets/icon.png $out/share/icons/hicolor/128x128/apps/postman.png
```
