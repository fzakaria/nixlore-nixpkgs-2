From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Sat, 17 Dec 2022 22:13:26 +0000
Message-ID: <206179.rc1051490280@nixpkgs.nixlore.dev>
In-Reply-To: <206179.patch.70cf02924e65@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.patch.70cf02924e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1051490280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -452,31 +473,33 @@ in
> [...]
> +      "d '${cfg.stateDir}/log' 0750 ${cfg.user} ${cfg.group} - -"
> +      "z '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -"
> +      "z '${cfg.stateDir}/.ssh' 0700 ${cfg.user} ${cfg.group} - -"
> +      "z '${cfg.stateDir}/conf' 0750 ${cfg.user} ${cfg.group} - -"
> +      "z '${cfg.customDir}' 0750 ${cfg.user} ${cfg.group} - -"
> +      "z '${cfg.customDir}/conf' 0750 ${cfg.user} ${cfg.group} - -"
> +      "z '${cfg.stateDir}/log' 0750 ${cfg.user} ${cfg.group} - -"
> +      "Z '${cfg.stateDir}' - ${cfg.user} ${cfg.group} - -"

recursively chmodding and chowning all files especially under repository can slow down tmpfiles.d a lot depending on the size of your gitea installation.
