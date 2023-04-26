From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] activitywatch: init at 0.12.2
Date: Wed, 26 Apr 2023 18:59:00 +0000
Message-ID: <202935.rc1178276475@nixpkgs.nixlore.dev>
In-Reply-To: <202935.patch.c175aa624b32@nixpkgs.nixlore.dev>
References: <202935@nixpkgs.nixlore.dev> <202935.patch.c175aa624b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202935#discussion_r1178276475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
> @@ -0,0 +1,232 @@
> [...]
> +    '';
> +
> +    postInstall = ''
> +      install -D resources/aw-qt.desktop $out/share/applications/aw-qt.desktop
> +
> +      # For the actual tray icon, see
> +      # https://github.com/ActivityWatch/aw-qt/blob/8ec5db941ede0923bfe26631acf241a4a5353108/aw_qt/trayicon.py#L211-L218
> +      install -D media/logo/logo.png $out/lib/python3.10/site-packages/media/logo/logo.png

```suggestion
      install -D media/logo/logo.png $out/${python.sitePackages}/media/logo/logo.png
```
