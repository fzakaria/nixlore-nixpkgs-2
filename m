From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/stage-2-init:_dont_use_install_to_create_?= =?utf-8?q?/etc/nixos_if_it's_a_s=E2=80=A6?=
Date: Sat, 09 Sep 2023 04:37:32 +0000
Message-ID: <254166.rc1320480090@nixpkgs.nixlore.dev>
In-Reply-To: <254166.patch.f25f2a4209f9@nixpkgs.nixlore.dev>
References: <254166@nixpkgs.nixlore.dev> <254166.patch.f25f2a4209f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254166#discussion_r1320480090
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -105,7 +105,7 @@ fi
>  
>  # Required by the activation script
>  install -m 0755 -d /etc
> -if [ -d "/etc/nixos" ]; then
> +if [ ! -h "/etc/nixos" ]; then

Maybe only if it doesn't exist? `! -e` depending on if the permission setting is important
