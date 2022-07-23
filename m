From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.kirigami-gallery: init at 22.04.3
Date: Sat, 23 Jul 2022 15:24:26 +0000
Message-ID: <182339.rc928134877@nixpkgs.nixlore.dev>
In-Reply-To: <182339.patch.e64d11fe8fd7@nixpkgs.nixlore.dev>
References: <182339@nixpkgs.nixlore.dev> <182339.patch.e64d11fe8fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182339#discussion_r928134877
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kirigami-gallery.nix b/pkgs/applications/kde/kirigami-gallery.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://apps.kde.org/kirigami2.gallery/";
> +    description = "View examples of Kirigami components";
> +    license = licenses.lgpl2;
> +    maintainers = with maintainers; [ shadowrz ];
> +    broken = lib.versionOlder qtbase.version "5.15";

`lib` is already in scope:
```suggestion
    broken = versionOlder qtbase.version "5.15";
```
