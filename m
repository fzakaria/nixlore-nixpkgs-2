From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dde-daemon: do not create /usr/share/uadp
Date: Fri, 05 May 2023 05:16:30 +0000
Message-ID: <229924.rc1185707247@nixpkgs.nixlore.dev>
In-Reply-To: <229924.patch.5bf047fdc027@nixpkgs.nixlore.dev>
References: <229924@nixpkgs.nixlore.dev> <229924.patch.5bf047fdc027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229924#discussion_r1185707247
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/go-package/dde-daemon/default.nix b/pkgs/desktops/deepin/go-package/dde-daemon/default.nix
> @@ -67,6 +67,9 @@ buildGoPackage rec {
>      substituteInPlace inputdevices/layout_list.go \
>        --replace "/usr/share/X11/xkb" "${xkeyboard_config}/share/X11/xkb"
>  
> +    substituteInPlace system/uadp/crypto.go \
> +      --replace "/usr/share/uadp" "/run/current-system/sw/share/uadp"

```suggestion
      --replace "/usr/share/uadp" "/var/lib/dde-daemon/uadp"
```
The /usr/share hierarchy is for  ***read-only*** architecture independent data files,  dde-daemon does not strictly comply with FHS


https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch04s11.html
https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch05s08.html
