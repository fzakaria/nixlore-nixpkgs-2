From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: add environmentFiles option
Date: Tue, 25 Apr 2023 14:08:02 +0000
Message-ID: <219602.rc1176574658@nixpkgs.nixlore.dev>
In-Reply-To: <219602.rc1175710183@nixpkgs.nixlore.dev>
References: <219602@nixpkgs.nixlore.dev> <219602.rc1175710183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219602#discussion_r1176574658
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -139,8 +154,14 @@ in {
> [...]
> +        ExecStartPre = lib.optional (cfg.environmentFiles != [])
> +          (pkgs.writeShellScript "pre-start" ''
> +            umask 077
> +            ${pkgs.envsubst}/bin/envsubst -i "${staticConfigFile}" > "${finalStaticConfigFile}"
> +          '');
>          ExecStart =
> -          "${cfg.package}/bin/traefik --configfile=${staticConfigFile}";
> +          "${cfg.package}/bin/traefik --configfile=${finalStaticConfigFile}";

Fixed.
