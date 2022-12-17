From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Sat, 17 Dec 2022 23:00:07 +0000
Message-ID: <206179.rc1051494689@nixpkgs.nixlore.dev>
In-Reply-To: <206179.rc1051490280@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.rc1051490280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1051494689
X-GitHub-Login: ThinkChaos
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

I only changed the group to be configurable here. Do you have a suggestion to improve this?
