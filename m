From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: enable sandbox mode
Date: Sun, 11 Apr 2021 15:08:53 +0000
Message-ID: <118961.rc611202442@nixpkgs.nixlore.dev>
In-Reply-To: <118961.patch.e075aeb8c011@nixpkgs.nixlore.dev>
References: <118961@nixpkgs.nixlore.dev> <118961.patch.e075aeb8c011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118961#discussion_r611202442
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -295,6 +295,32 @@ in
> [...]
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        ProtectControlGroups = true;
> +        RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
> +        RestrictNamespaces = true;
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = true;

I first had seconds thoughts if that would break lua support: https://redis.io/commands/eval
but redis does not support luajit but only interpretered lua so this will be never an issue.
