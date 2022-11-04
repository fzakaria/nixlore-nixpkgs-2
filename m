From: "kekrby" <kekrby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/modules/config/gtk/gtk-icon-cache:_do_not?= =?utf-8?q?_generate_icon_caches_=E2=80=A6?=
Date: Fri, 04 Nov 2022 14:54:46 +0000
Message-ID: <188467.rc1014124662@nixpkgs.nixlore.dev>
In-Reply-To: <188467.rc1013837481@nixpkgs.nixlore.dev>
References: <188467@nixpkgs.nixlore.dev> <188467.rc1013837481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188467#discussion_r1014124662
X-GitHub-Login: kekrby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/gtk/gtk-icon-cache.nix b/nixos/modules/config/gtk/gtk-icon-cache.nix
> @@ -52,10 +52,8 @@ with lib;
>  
>      environment.extraSetup = ''
>        # For each icon theme directory ...
> -
> -      find $out/share/icons -mindepth 1 -maxdepth 1 -print0 | while read -d $'\0' themedir
> +      find $out/share/icons -exec test -d {} ';' -mindepth 1 -maxdepth 1 -print0 | while read -d $'\0' themedir

`-type d` wouldn't work there as symlinks to directories would be ignored. `-xtype d` would work but I went with `-exec test -d {} ';'` as the former isn't POSIX compliant. I'm fine with either so feel free to request changes if you prefer the former.
