From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Fri, 07 Jul 2023 21:06:15 +0000
Message-ID: <201562.rc1256480136@nixpkgs.nixlore.dev>
In-Reply-To: <201562.patch.da65d1dd20ab@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.patch.da65d1dd20ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1256480136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
> @@ -0,0 +1,114 @@
> [...]
> +      serviceConfig = with lib.strings; {
> +        ExecStart = "${pkgs.osquery}/bin/osqueryd --flagfile ${flagfile}";
> +        PIDFile = cfg.flags.pidfile;
> +
> +        LogsDirectory = [ (removePrefix logsDirectoryPrefix cfg.flags.logger_path) ];
> +        StateDirectory = [
> +            (removePrefix stateDirectoryPrefix (dirname cfg.flags.database_path))
> +        ];

```suggestion
        LogsDirectory = removePrefix logsDirectoryPrefix cfg.flags.logger_path;
        StateDirectory = stateDirectoryPrefix (dirname cfg.flags.database_path);
```
we don't need lists if we don't overwrite things and then we need and empty entry first.
