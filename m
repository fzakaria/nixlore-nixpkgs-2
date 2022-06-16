From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Thu, 16 Jun 2022 23:18:34 +0000
Message-ID: <175919.rc899635758@nixpkgs.nixlore.dev>
In-Reply-To: <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.patch.12d45dc3131d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r899635758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -19,10 +19,12 @@ let
> [...]
> 
>    healthchecksManageScript = with pkgs; (writeShellScriptBin "healthchecks-manage" ''
> -    sudo -u healthchecks sh -s "$@" <<"EOF"
> +      if [[ "$USER" != "healthchecks" ]]; then
> +          echo "please run as user 'healtchecks'." >/dev/stderr
> +          exit 1
> +      fi
>        export $(cat ${environmentFile} | xargs);

👍🏼
