From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nfstrace: pull pending upstream inclusion fix for ncurses-6.3
Date: Tue, 30 Nov 2021 19:08:49 +0000
Message-ID: <146469.rc759581523@nixpkgs.nixlore.dev>
In-Reply-To: <146469.patch.568e4f57cee2@nixpkgs.nixlore.dev>
References: <146469@nixpkgs.nixlore.dev> <146469.patch.568e4f57cee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146469#discussion_r759581523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nfstrace/default.nix b/pkgs/tools/networking/nfstrace/default.nix
> @@ -22,11 +22,22 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    postPatch = ''
>      substituteInPlace CMakeLists.txt \
>        --replace "-Wno-braced-scalar-init" ""
> +    # -Wall -Wextra -Werror fails on clang and newer gcc
> +    substituteInPlace CMakeLists.txt \
> +      --replace "-Werror" ""

```suggestion
   # -Wall -Wextra -Werror fails on clang and newer gcc
    substituteInPlace CMakeLists.txt \
      --replace "-Wno-braced-scalar-init" "" \
      --replace "-Werror" ""
```
We could also do it like this.
