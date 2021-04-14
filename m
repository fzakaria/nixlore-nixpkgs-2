From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mikutter: 4.0.0 -> 4.1.4
Date: Wed, 14 Apr 2021 21:14:34 +0000
Message-ID: <119454.rc613591555@nixpkgs.nixlore.dev>
In-Reply-To: <119454.patch.b31d9d27bc8e@nixpkgs.nixlore.dev>
References: <119454@nixpkgs.nixlore.dev> <119454.patch.b31d9d27bc8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119454#discussion_r613591555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mikutter/default.nix b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
> @@ -1,82 +1,109 @@
> [...]
> -    rm -v README LICENSE
> +    desktop-file-install --dir $out/share/applications \
> +      --set-key Exec --set-value $out/bin/mikutter \
> +      --set-key Icon --set-value $out/opt/mikutter/core/skin/data/icon.png \
> +      deployment/appimage/mikutter.desktop
> +    rm -rv README LICENSE deployment
> +
> +    cp -rv . $out/opt/mikutter

```suggestion
    cp -r . $out/opt/mikutter
```
