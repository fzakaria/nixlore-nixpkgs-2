From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: init at 4.20230120.0
Date: Mon, 14 Nov 2022 10:23:34 +0000
Message-ID: <194841.rc1021319630@nixpkgs.nixlore.dev>
In-Reply-To: <194841.patch.894d836b7dc1@nixpkgs.nixlore.dev>
References: <194841@nixpkgs.nixlore.dev> <194841.patch.894d836b7dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194841#discussion_r1021319630
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bootloaders/limine/default.nix b/pkgs/tools/bootloaders/limine/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    pkgs.automake
> +    pkgs.nasm
> +    llvm.bintools
> +    llvm.clang
> +    llvm.lld
> +  ];
> +  configurePhase = ''
> +    ./configure --enable-uefi-x86_64 --enable-uefi-ia32 --enable-bios --prefix=/

Please set `configureFlags` instead
