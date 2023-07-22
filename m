From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/nano:_add_enable,_package_option,_do_not_?= =?utf-8?q?create_/etc/nanorc_by_=E2=80=A6?=
Date: Sat, 22 Jul 2023 20:48:33 +0000
Message-ID: <244324.rc1271341220@nixpkgs.nixlore.dev>
In-Reply-To: <244324.rc1271340143@nixpkgs.nixlore.dev>
References: <244324@nixpkgs.nixlore.dev> <244324.rc1271340143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244324#discussion_r1271341220
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
> @@ -32,20 +33,15 @@ in
> [...]
> -          ""
> -      ])
> -      ++ ( lib.optionals (cfg.nanorc != "") [
> -        "# The lines below have been set from value of programs.nano.nanorc"
> -        cfg.nanorc
> -      ])
> -    );
> +    programs.nano.nanorc = lib.mkIf cfg.syntaxHighlight ''

I got an idea, in system-path.nix we should check if nano is in defaultPackages and then enable based on that
