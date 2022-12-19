From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfxreconstruct: init at 0.9.15
Date: Mon, 19 Dec 2022 18:17:00 +0000
Message-ID: <202858.rc1052499039@nixpkgs.nixlore.dev>
In-Reply-To: <202858.patch.265690e33554@nixpkgs.nixlore.dev>
References: <202858@nixpkgs.nixlore.dev> <202858.patch.265690e33554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202858#discussion_r1052499039
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/gfxreconstruct/default.nix b/pkgs/tools/graphics/gfxreconstruct/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  ];
> +
> +  # The python script searches in subfolders, but we want to search in the same bin directory
> +  prePatch = ''
> +    substituteInPlace tools/gfxrecon/gfxrecon.py \
> +      --replace "scriptdir, '..', cmd" 'scriptdir'
> +
> +    # Fix build with gcc11

67-52 = 15 lines, all of them affecting C++ source code, none of them related to Nix/NixOS/Nixpkgs quirks.

Why don't you

1. create a `.patch` file?
2. send the patch to upstream developers too?
