From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/privacyidea: use envsubst to avoid leaking secrets to the store
Date: Wed, 31 Mar 2021 10:29:34 +0000
Message-ID: <116639.rc604781371@nixpkgs.nixlore.dev>
In-Reply-To: <116639.patch.4a4f7dfb7714@nixpkgs.nixlore.dev>
References: <116639@nixpkgs.nixlore.dev> <116639.patch.4a4f7dfb7714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116639#discussion_r604781371
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/privacyidea.nix b/nixos/modules/services/security/privacyidea.nix
> @@ -206,14 +218,18 @@ in
> [...]
>            psql = config.services.postgresql.package;
>          in ''
>            mkdir -p ${cfg.stateDir} /run/privacyidea
>            chown ${cfg.user}:${cfg.group} -R ${cfg.stateDir} /run/privacyidea
> +          ${lib.getBin pkgs.envsubst}/bin/envsubst -o ${cfg.stateDir}/privacyidea.cfg \
> +                                                   -i "${piCfgFile}"
> +          chown ${cfg.user}:${cfg.group} ${cfg.stateDir}/privacyidea.cfg
> +          chmod o-r ${cfg.stateDir}/privacyidea.cfg

This is racy and can leak the secrets, prefer `umask 077` before creating the file or setting `o-x` on the parent directory.
