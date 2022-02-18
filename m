From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orca-c: patch dependency resolution on darwin
Date: Fri, 18 Feb 2022 16:14:21 +0000
Message-ID: <160612.rc810143574@nixpkgs.nixlore.dev>
In-Reply-To: <160612.patch.2dff120cc1e6@nixpkgs.nixlore.dev>
References: <160612@nixpkgs.nixlore.dev> <160612.patch.2dff120cc1e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160612#discussion_r810143574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/orca-c/default.nix b/pkgs/applications/audio/orca-c/default.nix
> @@ -13,6 +13,8 @@ stdenv.mkDerivation {
>  
>    postPatch = ''
>      patchShebangs tool
> +    sed -i 's@ncurses_dir=.*@ncurses_dir="${ncurses}"@' tool
> +    sed -i 's@portmidi_dir=.*@portmidi_dir="${portmidi}"@' tool

```suggestion
    sed -i tool \
      -e 's@ncurses_dir=.*@ncurses_dir="${ncurses}"@' \
      -e 's@portmidi_dir=.*@portmidi_dir="${portmidi}"@' tool
```
