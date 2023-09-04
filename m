From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/nano:_add_enable,_package_option,_do_not_?= =?utf-8?q?create_/etc/nanorc_by_=E2=80=A6?=
Date: Mon, 04 Sep 2023 13:48:12 +0000
Message-ID: <244324.rc1314970020@nixpkgs.nixlore.dev>
In-Reply-To: <244324.patch.5b9cdda1c2ae@nixpkgs.nixlore.dev>
References: <244324@nixpkgs.nixlore.dev> <244324.patch.5b9cdda1c2ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244324#discussion_r1314970020
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
> @@ -32,20 +33,13 @@ in
> [...]
> -    );
> +  config = lib.mkIf cfg.enable {
> +    environment = {
> +      etc.nanorc.text = (lib.optionalString cfg.syntaxHighlight ''
> +        # load syntax highlighting files
> +        include "${cfg.package}/share/nano/*.nanorc"
> +      '') + cfg.nanorc;
> +      systemPackages = [ cfg.package ];

as previously noted this can interfere with `defaultPackages` and cause buildEnv conflicts with alternaive nano packages. to keep with current behavior it might be better to *enable* this module by default, turn syntax highlighting *off* by default, and remove nano from defaultPackages (with a note that the nano is enabled implicitly)?
