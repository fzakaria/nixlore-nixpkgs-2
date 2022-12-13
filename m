From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord4: install desktop item and icons, optional libadwaita
Date: Tue, 13 Dec 2022 10:54:05 +0000
Message-ID: <205632.rc1046986078@nixpkgs.nixlore.dev>
In-Reply-To: <205632.patch.f2a5bc37a0d0@nixpkgs.nixlore.dev>
References: <205632@nixpkgs.nixlore.dev> <205632.patch.f2a5bc37a0d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205632#discussion_r1046986078
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gtkcord4/default.nix b/pkgs/applications/audio/gtkcord4/default.nix
> @@ -36,8 +38,18 @@ buildGoModule rec {
> [...]
>    ];
>  
> +  tags = lib.optionals withLibadwaita [ "libadwaita" ];
> +
> +  postInstall = ''
> +    install -D -m 444 -t ${placeholder "out"}/share/applications .nix/com.github.diamondburned.gtkcord4.desktop
> +    install -D -m 444 internal/icons/svg/logo.svg ${placeholder "out"}/share/icons/hicolor/scalable/apps/gtkcord4.svg
> +    install -D -m 444 internal/icons/png/logo.png ${placeholder "out"}/share/icons/hicolor/256x256/apps/gtkcord4.png

while this does work, I think `$out` reads better:
```suggestion
    install -D -m 444 -t $out/share/applications .nix/com.github.diamondburned.gtkcord4.desktop
    install -D -m 444 internal/icons/svg/logo.svg $out/share/icons/hicolor/scalable/apps/gtkcord4.svg
    install -D -m 444 internal/icons/png/logo.png $out/share/icons/hicolor/256x256/apps/gtkcord4.png
```
