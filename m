From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/nano:_add_enable,_package_option,_do_not_?= =?utf-8?q?create_/etc/nanorc_by_=E2=80=A6?=
Date: Mon, 24 Jul 2023 02:48:57 +0000
Message-ID: <244324.rc1271672775@nixpkgs.nixlore.dev>
In-Reply-To: <244324.patch.5b9cdda1c2ae@nixpkgs.nixlore.dev>
References: <244324@nixpkgs.nixlore.dev> <244324.patch.5b9cdda1c2ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244324#discussion_r1271672775
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
> @@ -2,14 +2,14 @@
> [...]
>  {
> -  ###### interface
> -
>    options = {
>      programs.nano = {
> +      enable = lib.mkEnableOption (lib.mdDoc "nano");
> +
> +      package = lib.mkPackageOption pkgs "nano" { };

```suggestion
      package = lib.mkPackageOptionMD pkgs "nano" { };
```
