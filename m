From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-occ: replace sudo with su
Date: Sun, 25 Apr 2021 10:32:52 +0000
Message-ID: <114966.rc619792227@nixpkgs.nixlore.dev>
In-Reply-To: <114966.patch.a4aba3a769ff@nixpkgs.nixlore.dev>
References: <114966@nixpkgs.nixlore.dev> <114966.patch.a4aba3a769ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114966#discussion_r619792227
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -33,12 +33,12 @@ let
>    occ = pkgs.writeScriptBin "nextcloud-occ" ''
>      #! ${pkgs.runtimeShell}
>      cd ${cfg.package}
> -    sudo=exec
> +    su=exec
>      if [[ "$USER" != nextcloud ]]; then
> -      sudo='exec /run/wrappers/bin/sudo -u nextcloud --preserve-env=NEXTCLOUD_CONFIG_DIR --preserve-env=OC_PASS'

This probably needs a different approach: su doesn't take --preserve-env, so this would need to be --preserve-environment but you might not want the _entire_ environment.
