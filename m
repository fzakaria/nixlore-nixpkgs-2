From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-occ: replace sudo with su
Date: Tue, 08 Feb 2022 20:12:40 +0000
Message-ID: <114966.rc802019884@nixpkgs.nixlore.dev>
In-Reply-To: <114966.rc619792227@nixpkgs.nixlore.dev>
References: <114966@nixpkgs.nixlore.dev> <114966.rc619792227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114966#discussion_r802019884
X-GitHub-Login: eyJhb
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

I have changed this, and currently su will perserve the env.
Seeing as this is being run by systemd services, etc. most of the time it should be OK.

I don't think there should be any issues with doing this.
I will check later/tomorrow and see how it works.

Are there any objections to this?
