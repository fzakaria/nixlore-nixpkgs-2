From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/modules/config/gtk/gtk-icon-cache:_do_not?= =?utf-8?q?_generate_icon_caches_=E2=80=A6?=
Date: Wed, 16 Nov 2022 01:03:00 +0000
Message-ID: <188467.rc1023401525@nixpkgs.nixlore.dev>
In-Reply-To: <188467.rc1013837481@nixpkgs.nixlore.dev>
References: <188467@nixpkgs.nixlore.dev> <188467.rc1013837481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188467#discussion_r1023401525
X-GitHub-Login: SuperSandro2000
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

> would work but I went with `-exec test -d {} ';'` as the former isn't POSIX compliant.

That doesn't really matter for nixpkgs because we always use gnu tools.
