From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php8*: disable PCRE2 JIT SEAlloc to avoid crashes
Date: Sat, 13 Aug 2022 19:46:49 +0000
Message-ID: <184634.rc945183483@nixpkgs.nixlore.dev>
In-Reply-To: <184634.patch.6dc3ef5e1a99@nixpkgs.nixlore.dev>
References: <184634@nixpkgs.nixlore.dev> <184634.patch.6dc3ef5e1a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184634#discussion_r945183483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pcre2/default.nix b/pkgs/development/libraries/pcre2/default.nix
> @@ -17,9 +18,9 @@ stdenv.mkDerivation rec {
> [...]
>      # only enable jit on supported platforms which excludes Apple Silicon, see https://github.com/zherczeg/sljit/issues/51
>      "--enable-jit=auto"
> -    # fix pcre jit in systemd units that set MemoryDenyWriteExecute=true like gitea
> -    "--enable-jit-sealloc"
> -  ];
> +  ]
> +  # fix pcre jit in systemd units that set MemoryDenyWriteExecute=true like gitea
> +  ++ lib.optional (withJitSealloc) "--enable-jit-sealloc";

```suggestion
  ++ lib.optional withJitSealloc "--enable-jit-sealloc";
```
