From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/znc: harden systemd unit
Date: Wed, 06 Dec 2023 17:58:14 +0000
Message-ID: <122241.rc1417762141@nixpkgs.nixlore.dev>
In-Reply-To: <122241.patch.5986f233a6e7@nixpkgs.nixlore.dev>
References: <122241@nixpkgs.nixlore.dev> <122241.patch.5986f233a6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122241#discussion_r1417762141
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
> @@ -258,6 +258,34 @@ in
> [...]
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        ProtectProc = "invisible";
> +        ProtectSystem = "strict";
> +        ReadWritePaths = [ cfg.dataDir ];
> +        RemoveIPC = true;
> +        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];

I haven't gotten to the entire "why" of the issue yet (see below), but this needs to include `AF_UNIX` in order for ZNC to make host lookups, because of nscd.

Is anyone running this in a default configuration who *doesn't* have DNS lookup issues? I'm not sure why I'd be running into issues and nobody else is, I don't have an abnormal nsswitch configuration or anything...
