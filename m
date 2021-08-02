From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djv: init at 2.0.8-unstable-2021-07-31
Date: Mon, 02 Aug 2021 09:33:45 +0000
Message-ID: <132309.rc680820907@nixpkgs.nixlore.dev>
In-Reply-To: <132309.patch.41d6e94bdf9f@nixpkgs.nixlore.dev>
References: <132309@nixpkgs.nixlore.dev> <132309.patch.41d6e94bdf9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132309#discussion_r680820907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/djv/default.nix b/pkgs/applications/graphics/djv/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +    # pull in opencolorio's dependencies (tixml and yaml libraries). Avoid
> +    # this by linking it statically instead.
> +
> +    sed -i 's/PATH_SUFFIXES static//' \
> +        cmake/Modules/FindOCIO.cmake
> +
> +    sed -i '/OpenColorIO_STATIC/d' \
> +        cmake/Modules/FindOCIO.cmake

```suggestion
    sed cmake/Modules/FindOCIO.cmake -i \
      -e 's/PATH_SUFFIXES static//' \
      -e '/OpenColorIO_STATIC/d'
```
