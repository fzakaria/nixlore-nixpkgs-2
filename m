From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: harden systemd unit and fix deprecation warnings
Date: Sun, 25 Apr 2021 09:19:31 +0000
Message-ID: <120536.rc619782149@nixpkgs.nixlore.dev>
In-Reply-To: <120536.patch.a2d1d16af82b@nixpkgs.nixlore.dev>
References: <120536@nixpkgs.nixlore.dev> <120536.patch.a2d1d16af82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120536#discussion_r619782149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
> @@ -233,15 +233,49 @@ in
> [...]
> +        ProtectHostname = true;
> +        ProtectKernelLogs = true;
>          ProtectKernelModules = true;
>          ProtectKernelTunables = true;
> -        NoNewPrivileges = true;
> +        ProtectProc = "invisible";
> +        ProcSubset = "pid";
> +        #ProtectSystem = "strict";

```suggestion
```
