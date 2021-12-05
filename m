From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtree: init at 2.0.0
Date: Sun, 05 Dec 2021 07:15:51 +0000
Message-ID: <148567.rc762520938@nixpkgs.nixlore.dev>
In-Reply-To: <148567.patch.c549f68b7dcf@nixpkgs.nixlore.dev>
References: <148567@nixpkgs.nixlore.dev> <148567.patch.c549f68b7dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148567#discussion_r762520938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtree/default.nix b/pkgs/development/tools/misc/libtree/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      sha256 = "sha256-vdFmmBdBiOT3QBcwd3SuiolcaFTFAb88kU1KN8229K0=";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace src/main.cpp \
> +      --replace "std::string strip = \"strip\";" "std::string strip = \"${binutils.out}/bin/strip\";" \
> +      --replace "std::string chrpath = \"chrpath\";" "std::string chrpath = \"${chrpath.out}/bin/chrpath\";"

```suggestion
      --replace "std::string strip = \"strip\";" "std::string strip = \"${binutils}/bin/strip\";" \
      --replace "std::string chrpath = \"chrpath\";" "std::string chrpath = \"${chrpath}/bin/chrpath\";"
```
Isn't the right path chosen?
