From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: make dugite use the `git` in nixpkgs
Date: Mon, 27 Jun 2022 02:02:41 +0000
Message-ID: <177704.rc906916599@nixpkgs.nixlore.dev>
In-Reply-To: <177704.rc906755169@nixpkgs.nixlore.dev>
References: <177704@nixpkgs.nixlore.dev> <177704.rc906755169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177704#discussion_r906916599
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -29,6 +28,12 @@ stdenv.mkDerivation rec {
>      cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
>      cp -a ${appimageContents}/Logseq.desktop $out/share/applications/${pname}.desktop
>  
> +    # remove the `git` in `dugite` because we want the `git` in `nixpkgs`
> +    chmod +w -R $out/share/${pname}/resources/app/node_modules/dugite/git
> +    chmod +w $out/share/${pname}/resources/app/node_modules/dugite
> +    rm -rf $out/share/${pname}/resources/app/node_modules/dugite/git
> +    chmod -w $out/share/${pname}/resources/app/node_modules/dugite

It seems that these files are extracted from appimage and with permission `r-xr-xr-x`. So it's necessary to set the write permission to remove the `git` directory.

I'm not familiar with `nix` and I get the permission info as following:

```
$ ls -l $out/share/logseq/resources/app/node_modules
total 0
dr-xr-xr-x 1 nixbld1 nixbld   0 Jan  1  1970 '@develar'/
dr-xr-xr-x 1 nixbld1 nixbld   6 Jan  1  1970 '@electron'/
dr-xr-xr-x 1 nixbld1 nixbld   0 Jan  1  1970 '@electron-forge'/
......
dr-xr-xr-x 1 nixbld1 nixbld 230 Jan  1  1970  dugite/
......
```
