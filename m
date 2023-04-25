From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6: build qtdoc and some clear up
Date: Tue, 25 Apr 2023 18:39:09 +0000
Message-ID: <223271.rc1176894696@nixpkgs.nixlore.dev>
In-Reply-To: <223271.patch.a0402498c24a@nixpkgs.nixlore.dev>
References: <223271@nixpkgs.nixlore.dev> <223271.patch.a0402498c24a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223271#discussion_r1176894696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdoc.nix b/pkgs/development/libraries/qt-6/modules/qtdoc.nix
> @@ -1,9 +1,27 @@
> [...]
>  }:
>  
>  qtModule {
>    pname = "qtdoc";
> +  # avoid fix-qt-builtin-paths hook substitute QT_INSTALL_DOCS to qtdoc's path
> +  prePatch = ''
> +    for file in $(grep -rl '$QT_INSTALL_DOCS'); do
> +      echo "fixQtDocPaths: Fixing Qt Doc paths in $file..."

```suggestion
```
