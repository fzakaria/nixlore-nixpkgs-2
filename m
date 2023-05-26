From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6: build qtdoc and some clear up
Date: Fri, 26 May 2023 12:09:57 +0000
Message-ID: <223271.rc1206690908@nixpkgs.nixlore.dev>
In-Reply-To: <223271.patch.a0402498c24a@nixpkgs.nixlore.dev>
References: <223271@nixpkgs.nixlore.dev> <223271.patch.a0402498c24a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223271#discussion_r1206690908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdoc.nix b/pkgs/development/libraries/qt-6/modules/qtdoc.nix
> @@ -1,9 +1,26 @@
> [...]
>  
>  qtModule {
>    pname = "qtdoc";
> +  # avoid fix-qt-builtin-paths hook substitute QT_INSTALL_DOCS to qtdoc's path
> +  postPatch = ''
> +    for file in $(grep -rl '$QT_INSTALL_DOCS'); do
> +      substituteInPlace $file \
> +          --replace '$QT_INSTALL_DOCS' "${qtbase}/share/doc"

```suggestion
        --replace '$QT_INSTALL_DOCS' "${qtbase}/share/doc"
```
