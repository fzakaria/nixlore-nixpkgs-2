From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/croc: init
Date: Fri, 24 Jul 2020 05:25:29 +0000
Message-ID: <93629.rc459857450@nixpkgs.nixlore.dev>
In-Reply-To: <93629.rc459053088@nixpkgs.nixlore.dev>
References: <93629@nixpkgs.nixlore.dev> <93629.rc459053088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93629#discussion_r459857450
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/croc.nix b/nixos/modules/services/networking/croc.nix
> @@ -0,0 +1,78 @@
> [...]
> +        DynamicUser = true;
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = true;
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;
> +        PrivateMounts = true;
> +        PrivateNetwork = false;
> +        PrivateTmp = true;

Indeed, this is not the smallest config possible to get an equivalent security, but this list of options matches the report of `systemd-analyze security $service` and I'm using it systematically because:
1. well.. securing services is already too much time consuming for me (eg. `SystemCallFilter=`) so I pass on polishing the options :P
2. and also to avoid any surprise (eg. if one day `DynamicUser=` is removed but the security is not restricted accordingly).
