From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6: build qtdoc and some clear up
Date: Thu, 30 Mar 2023 13:08:05 +0000
Message-ID: <223271.rc1153239457@nixpkgs.nixlore.dev>
In-Reply-To: <223271.patch.a0402498c24a@nixpkgs.nixlore.dev>
References: <223271@nixpkgs.nixlore.dev> <223271.patch.a0402498c24a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223271#discussion_r1153239457
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdoc.nix b/pkgs/development/libraries/qt-6/modules/qtdoc.nix
> @@ -1,9 +1,27 @@
> [...]
> +  prePatch = ''
> +    for file in $(grep -rl '$QT_INSTALL_DOCS'); do
> +      echo "fixQtDocPaths: Fixing Qt Doc paths in $file..."
> +      substituteInPlace $file \
> +          --replace '$QT_INSTALL_DOCS' "${qtbase}/share/doc"
> +    done
> +  '';
> +  nativeBuildInputs = [ qttools.dev ];

```suggestion
  nativeBuildInputs = [ qttools ];
```
