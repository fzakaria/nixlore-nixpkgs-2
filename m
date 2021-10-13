From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gzip:_use_hiPrio_to_avoid_clashes_with_ncompres?= =?utf-8?q?s,_see_https://github.=E2=80=A6?=
Date: Wed, 13 Oct 2021 02:55:01 +0000
Message-ID: <141275.rc727659622@nixpkgs.nixlore.dev>
In-Reply-To: <141275.rc726509026@nixpkgs.nixlore.dev>
References: <141275@nixpkgs.nixlore.dev> <141275.rc726509026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141275#discussion_r727659622
X-GitHub-Login: Artturin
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

https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/tools/compression/ncompress/builder.sh

This hasn't been touched in 10 years and other distros don't have zcat in ncompress so let's just remove the symlink
