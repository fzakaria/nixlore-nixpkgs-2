From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepgit: init at 4.3
Date: Mon, 26 Dec 2022 21:08:40 +0000
Message-ID: <207812.rc1057345046@nixpkgs.nixlore.dev>
In-Reply-To: <207812.patch.7724ff072135@nixpkgs.nixlore.dev>
References: <207812@nixpkgs.nixlore.dev> <207812.patch.7724ff072135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207812#discussion_r1057345046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/deepgit/default.nix b/pkgs/applications/version-management/deepgit/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +      ];
> +      icon = pname;
> +    }}/share/applications $out/share
> +    for icon_size in 32 48 64 128 256; do
> +      path=$icon_size'x'$icon_size
> +      icon=bin/${pname}-$icon_size.png
> +      mkdir -p $out/share/icons/hicolor/$path/apps
> +      cp $icon $out/share/icons/hicolor/$path/apps/${pname}.png

```suggestion
      icon=bin/deepgit-$icon_size.png
      mkdir -p $out/share/icons/hicolor/$path/apps
      cp $icon $out/share/icons/hicolor/$path/apps/deepgit.png
```
