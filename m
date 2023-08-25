From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunar-client: adapt and update to 3.0.7
Date: Fri, 25 Aug 2023 17:22:57 +0000
Message-ID: <243779.rc1305942245@nixpkgs.nixlore.dev>
In-Reply-To: <243779.patch.75ce7214f11b@nixpkgs.nixlore.dev>
References: <243779@nixpkgs.nixlore.dev> <243779.patch.75ce7214f11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243779#discussion_r1305942245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/lunar-client/default.nix b/pkgs/games/lunar-client/default.nix
> @@ -1,45 +1,37 @@
> [...]
> +appimageTools.wrapType2 rec {
> +  inherit pname version src;
>  
>    extraInstallCommands = ''
> -    mkdir -p $out/share/applications
> -    cp ${desktopItem}/share/applications/* $out/share/applications
> -    cp -r ${appimageContents}/usr/share/icons/ $out/share/
> +    mv $out/bin/{${name},${pname}}

```suggestion
    mv $out/bin/{${pname}-${version},${pname}}
```
