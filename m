From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: add kernel module msr
Date: Wed, 17 Nov 2021 20:19:26 +0000
Message-ID: <146422.rc751605021@nixpkgs.nixlore.dev>
In-Reply-To: <146422.patch.47f638403e3d@nixpkgs.nixlore.dev>
References: <146422@nixpkgs.nixlore.dev> <146422.patch.47f638403e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146422#discussion_r751605021
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
> @@ -51,14 +51,19 @@ with lib;
> [...]
>        serviceConfig = {
>          ExecStartPre = "${cfg.package}/bin/xmrig --config=${configFile} --dry-run";
>          ExecStart = "${cfg.package}/bin/xmrig --config=${configFile}";
> -        DynamicUser = true;
> +        PrivateTmp = true;
> +        ProtectHome = true;
> +        ProtectSystem = "strict";
> +        NoNewPrivileges = true;

Does this also works?

```suggestion
        NoNewPrivileges = true;
        PrivateDevices = true;
        LockPersonality = true;
        RestrictNamespaces = true;
        RestrictRealtime = true;
        RestrictSUIDSGID = true;
```
