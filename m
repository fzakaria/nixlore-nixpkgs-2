From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Thu, 25 May 2023 19:19:02 +0000
Message-ID: <228288.rc1205919215@nixpkgs.nixlore.dev>
In-Reply-To: <228288.patch.fd3f5471b0c2@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.patch.fd3f5471b0c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1205919215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mqtt2influxdb.nix b/nixos/modules/services/misc/mqtt2influxdb.nix
> @@ -0,0 +1,248 @@
> [...]
> +      serviceConfig = {
> +        EnvironmentFile = cfg.environmentFiles;
> +        ExecStartPre = lib.optional envConfig
> +          (pkgs.writeShellScript "pre-start" ''
> +            umask 077
> +            ${pkgs.envsubst}/bin/envsubst -i "${configFile}" -o "${finalConfig}"
> +          '');
> +        ExecStart="${cfg.package}/bin/mqtt2influxdb -dc ${finalConfig}";

```suggestion
        ExecStart = "${cfg.package}/bin/mqtt2influxdb -dc ${finalConfig}";
```
