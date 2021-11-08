From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix --install-bootloader
Date: Mon, 08 Nov 2021 15:30:29 +0000
Message-ID: <144429.rc744836847@nixpkgs.nixlore.dev>
In-Reply-To: <144429.rc744113716@nixpkgs.nixlore.dev>
References: <144429@nixpkgs.nixlore.dev> <144429.rc744113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144429#discussion_r744836847
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -100,7 +100,7 @@ while [ "$#" -gt 0 ]; do
>          shift 1
>          ;;
>        --use-remote-sudo)
> -        maybeSudo=(sudo --)
> +        maybeSudo=(sudo --preserve-env=NIXOS_INSTALL_BOOTLOADER --)

i meant
```diff
diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index ffbffdbcebb..b6d3b4f50a8 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -31,7 +31,7 @@ buildHost=localhost
 targetHost=
 remoteSudo=
 # comma separated list of vars to preserve when using sudo
-preservedSudoVars=
+preservedSudoVars="NIXOS_INSTALL_BOOTLOADER"
 
 while [ "$#" -gt 0 ]; do
     i="$1"; shift 1
@@ -46,11 +46,9 @@ while [ "$#" -gt 0 ]; do
       --install-grub)
         echo "$0: --install-grub deprecated, use --install-bootloader instead" >&2
         export NIXOS_INSTALL_BOOTLOADER=1
-        preservedSudoVars="NIXOS_INSTALL_BOOTLOADER"${preservedSudoVars:+,$preservedSudoVars}
         ;;
       --install-bootloader)
         export NIXOS_INSTALL_BOOTLOADER=1
-        preservedSudoVars="NIXOS_INSTALL_BOOTLOADER"${preservedSudoVars:+,$preservedSudoVars}
         ;;
       --no-build-nix)
         buildNix=
```
