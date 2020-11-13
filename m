From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] treewide: Qt5.X -> Qt5.15 (when possible)
Date: Fri, 13 Nov 2020 11:23:03 +0000
Message-ID: <102840.rc522890017@nixpkgs.nixlore.dev>
In-Reply-To: <102840.patch.bb18d1dcf1a7@nixpkgs.nixlore.dev>
References: <102840@nixpkgs.nixlore.dev> <102840.patch.bb18d1dcf1a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102840#discussion_r522890017
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sigil/default.nix b/pkgs/applications/editors/sigil/default.nix
> @@ -24,6 +24,10 @@ mkDerivation rec {
>      python3Packages.lxml
>    ];
>  
> +  prePatch = ''
> +    sed -i '6d' src/Resource_Files/bash/sigil-sh_install

This is likely to silently break if the package is updated. Let's do something else, like

```suggestion
    sed -i '/^QTLIB_DIR=/ d' src/Resource_Files/bash/sigil-sh_install
```
