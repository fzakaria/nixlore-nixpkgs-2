From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/nano:_add_enable,_package_option,_do_not_?= =?utf-8?q?create_/etc/nanorc_by_=E2=80=A6?=
Date: Sun, 23 Jul 2023 18:28:37 +0000
Message-ID: <244324.rc1271540458@nixpkgs.nixlore.dev>
In-Reply-To: <244324.rc1271340307@nixpkgs.nixlore.dev>
References: <244324@nixpkgs.nixlore.dev> <244324.rc1271340307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244324#discussion_r1271540458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
> @@ -32,20 +33,15 @@ in
> [...]
> -      ++ ( lib.optionals (cfg.nanorc != "") [
> -        "# The lines below have been set from value of programs.nano.nanorc"
> -        cfg.nanorc
> -      ])
> -    );
> +    programs.nano.nanorc = lib.mkIf cfg.syntaxHighlight ''
> +      # load syntax highlighting files
> +      include "${cfg.package}/share/nano/*.nanorc"

explicitly moved it before

> is lib.types.lines additive or will this override the config?

yes, unless other priorities like mkForce are used.
