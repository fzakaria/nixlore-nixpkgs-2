From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gzip:_use_hiPrio_to_avoid_clashes_with_ncompres?= =?utf-8?q?s,_see_https://github.=E2=80=A6?=
Date: Mon, 11 Oct 2021 19:05:21 +0000
Message-ID: <141275.rc726509026@nixpkgs.nixlore.dev>
In-Reply-To: <141275.patch.c5fd33229e25@nixpkgs.nixlore.dev>
References: <141275@nixpkgs.nixlore.dev> <141275.patch.c5fd33229e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141275#discussion_r726509026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5957,7 +5957,8 @@ with pkgs;
>  
>    gvproxy = callPackage ../tools/networking/gvproxy { };
>  
> -  gzip = callPackage ../tools/compression/gzip { };
> +  gzip = hiPrio (callPackage ../tools/compression/gzip { });
> +  # hiPrio for collisions with ncompress (zcat)

```suggestion
  # hiPrio for collisions with ncompress (zcat)
  gzip = hiPrio (callPackage ../tools/compression/gzip { });
```

Did you consider to remove ncompress from the zcat package?
