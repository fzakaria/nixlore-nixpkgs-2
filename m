From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/esphome: init module
Date: Thu, 23 Mar 2023 13:20:01 +0000
Message-ID: <222617.rc1146188086@nixpkgs.nixlore.dev>
In-Reply-To: <222617.patch.8df62ec46c28@nixpkgs.nixlore.dev>
References: <222617@nixpkgs.nixlore.dev> <222617.patch.8df62ec46c28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222617#discussion_r1146188086
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
> @@ -0,0 +1,153 @@
> [...]
> +        ProtectHostname = true;
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        ProtectProc = "invisible";
> +        ProcSubset = "pid";
> +        ProtectSystem = "strict";
> +        RemoveIPC = true;

From the systemd-exec man page https://www.freedesktop.org/software/systemd/man/systemd.exec.html#DynamicUser= : 

> If DynamicUser= is enabled, RemoveIPC= and PrivateTmp= are implied (and cannot be turned off). 

I think we can remove these two declarations here.
