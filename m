From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/traefik: add environmentFiles option
Date: Mon, 24 Apr 2023 19:40:53 +0000
Message-ID: <219602.rc1175710183@nixpkgs.nixlore.dev>
In-Reply-To: <219602.patch.d568766fc751@nixpkgs.nixlore.dev>
References: <219602@nixpkgs.nixlore.dev> <219602.patch.d568766fc751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219602#discussion_r1175710183
X-GitHub-Login: SuperSandro2000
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

```suggestion
        ExecStart = "${cfg.package}/bin/traefik --configfile=${finalStaticConfigFile}";
```
