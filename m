From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Tue, 25 Jul 2023 17:27:20 +0000
Message-ID: <244326.rc1273872253@nixpkgs.nixlore.dev>
In-Reply-To: <244326.patch.b90555efe6e5@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.patch.b90555efe6e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1273872253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtfm/default.nix b/pkgs/applications/misc/rtfm/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    # added chmod +w for copied docs to prevent error:
> +    # `Error opening file with mode 'wb': '.../style.css': Permission denied`
> +    ./patches/enable-write-permissions.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace Makefile --replace "crystal run src/create_crystal_docset.cr" "crystal src/create_crystal_docset.cr ${crystal}/share/doc/crystal/api/"
> +    substituteInPlace Makefile --replace "crystal run src/create_gtk_docset.cr" "crystal src/create_gtk_docset.cr gtk-doc/"

```suggestion
    substituteInPlace Makefile \
      --replace "crystal run src/create_crystal_docset.cr" "crystal src/create_crystal_docset.cr ${crystal}/share/doc/crystal/api/" \
      --replace "crystal run src/create_gtk_docset.cr" "crystal src/create_gtk_docset.cr gtk-doc/"
```
