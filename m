From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterspades: init at 0.1.5
Date: Thu, 13 Jul 2023 20:39:09 +0000
Message-ID: <228973.rc1263033614@nixpkgs.nixlore.dev>
In-Reply-To: <228973.patch.f5738361a8d0@nixpkgs.nixlore.dev>
References: <228973@nixpkgs.nixlore.dev> <228973.patch.f5738361a8d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228973#discussion_r1263033614
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/betterspades/default.nix b/pkgs/games/betterspades/default.nix
> @@ -0,0 +1,286 @@
> [...]
> +    "-DFETCHCONTENT_SOURCE_DIR_VXL=${srcs.libvxl}"
> +    "-DFETCHCONTENT_SOURCE_DIR_CGLM=${cglm.src}"
> +  ];
> +
> +  # all .c and .h files in repo have CRLF line endings. This makes patching difficult.
> +  prePatch = ''
> +    find . -name '*.c' -exec dos2unix {} +
> +    find . -name '*.h' -exec dos2unix {} +

```suggestion
    find . -name '*.c' -or -name '*.h' -exec dos2unix {} +
```
