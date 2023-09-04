From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.fish: use buildPackages for building completions/translations
Date: Mon, 04 Sep 2023 00:58:27 +0000
Message-ID: <151697.rc1314349842@nixpkgs.nixlore.dev>
In-Reply-To: <151697.patch.93ce871a2b5f@nixpkgs.nixlore.dev>
References: <151697@nixpkgs.nixlore.dev> <151697.patch.93ce871a2b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151697#discussion_r1314349842
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -36,8 +36,8 @@ let
> 
>    babelfishTranslate = path: name:
>      pkgs.runCommand "${name}.fish" {
> -      nativeBuildInputs = [ pkgs.babelfish ];
> -    } "${pkgs.babelfish}/bin/babelfish < ${path} > $out;";
> +      nativeBuildInputs = [ pkgs.buildPackages.babelfish ];

This was fixed by setting pkgs to __splicedPackages in the module system
