From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-wlr: add grim to PATH
Date: Wed, 28 Apr 2021 19:08:21 +0000
Message-ID: <120879.rc622462791@nixpkgs.nixlore.dev>
In-Reply-To: <120879.patch.ea2fae26e712@nixpkgs.nixlore.dev>
References: <120879@nixpkgs.nixlore.dev> <120879.patch.ea2fae26e712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120879#discussion_r622462791
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal-wlr/default.nix b/pkgs/development/libraries/xdg-desktop-portal-wlr/default.nix
> @@ -13,13 +13,17 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [ pipewire wayland systemd libdrm ];
>  
>    mesonFlags = [
>      "-Dsd-bus-provider=libsystemd"
>    ];
>  
> +  postInstall = ''
> +    wrapProgram $out/libexec/xdg-desktop-portal-wlr --prefix PATH ":" ${grim}/bin

Nitpick:

```suggestion
    wrapProgram $out/libexec/xdg-desktop-portal-wlr --prefix PATH ":" ${lib.makeBinPath [ grim ]}
```
