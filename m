From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils, ntfs3g: don't pull in `kmod` on darwin
Date: Sun, 24 Jul 2022 19:29:03 +0000
Message-ID: <182720.rc928302550@nixpkgs.nixlore.dev>
In-Reply-To: <182720.rc928288119@nixpkgs.nixlore.dev>
References: <182720@nixpkgs.nixlore.dev> <182720.rc928288119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182720#discussion_r928302550
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/pciutils/default.nix b/pkgs/tools/system/pciutils/default.nix
> @@ -14,8 +14,10 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ zlib kmod which ] ++
> -    lib.optional stdenv.hostPlatform.isDarwin IOKit;
> +  buildInputs = [ zlib ]
> +    ++ lib.optional stdenv.hostPlatform.isLinux kmod
> +    ++ [ which ]

Target reordering introduces 12K rebuilds:

```
$  ./maintainers/scripts/rebuild-amount.sh HEAD^
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
      1 pkgs-lib-tests
      3 x86_64-darwin
  12621 x86_64-linux
```

Our whole queue right now is 15K builds. I'll retarget against `staging`.
