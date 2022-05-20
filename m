From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigervnc: add support for darwin
Date: Fri, 20 May 2022 20:46:49 +0000
Message-ID: <173797.rc878535815@nixpkgs.nixlore.dev>
In-Reply-To: <173797.patch.1d75d656e002@nixpkgs.nixlore.dev>
References: <173797@nixpkgs.nixlore.dev> <173797.patch.1d75d656e002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173797#discussion_r878535815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/tigervnc/default.nix b/pkgs/tools/admin/tigervnc/default.nix
> @@ -76,31 +92,70 @@ stdenv.mkDerivation rec {
> [...]
>        --prefix PATH : ${lib.makeBinPath (with xorg; [ xterm twm xsetroot xauth ]) }
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    undmg TigerVNC-$version.dmg
> +    mkdir -p $out/Applications
> +    mv 'TigerVNC Viewer ${version}.app' $out/Applications/
> +    rm $out/bin/vncviewer
> +    touch $out/bin/vncviewer
> +    echo "#!/bin/bash" >> $out/bin/vncviewer

```suggestion
    echo "#!/bin/bash" > $out/bin/vncviewer
```
