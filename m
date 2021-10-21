From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ventoy-bin: 1.0.51 -> 1.0.56
Date: Thu, 21 Oct 2021 19:49:16 +0000
Message-ID: <141616.rc733998391@nixpkgs.nixlore.dev>
In-Reply-To: <141616.patch.a5a890e252f2@nixpkgs.nixlore.dev>
References: <141616@nixpkgs.nixlore.dev> <141616.patch.a5a890e252f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141616#discussion_r733998391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
> @@ -1,24 +1,37 @@
> [...]
>  
> -  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
> -  buildInputs = [ hexdump exfat dosfstools e2fsprogs xz util-linux bash parted ];
> +  nativeBuildInputs = [ autoPatchelfHook makeWrapper ]
> +  ++ optional withQt5 qt5.wrapQtAppsHook;
> +  buildInputs = [ hexdump exfat dosfstools e2fsprogs xz util-linux bash parted ]
> +  ++ optional withGtk3 gtk3
> +  ++ optionals withQt5 [ qt5.qtbase ];

```suggestion
    ++ optional withQt5 qt5.wrapQtAppsHook;
  buildInputs = [ hexdump exfat dosfstools e2fsprogs xz util-linux bash parted ]
    ++ optional withGtk3 gtk3
    ++ optional withQt5 qt5.qtbase;
```
