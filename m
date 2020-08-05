From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postfix: systemd sandbox
Date: Wed, 05 Aug 2020 08:22:54 +0000
Message-ID: <93305.rc465557834@nixpkgs.nixlore.dev>
In-Reply-To: <93305.patch.7b285fb877a7@nixpkgs.nixlore.dev>
References: <93305@nixpkgs.nixlore.dev> <93305.patch.7b285fb877a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93305#discussion_r465557834
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -719,44 +766,33 @@ in
> [...]
> +            PrivateTmp = true;
> +            ProtectClock = true;
> +            ProtectControlGroups = true;
> +            ProtectHostname = true;
> +            ProtectKernelLogs = true;
> +            ProtectKernelModules = true;
> +            ProtectKernelTunables = true;
> +            ProtectSystem = "full";

Does this still allow other milters? I know that our rspamd integration for postfix for example creates a socket in `/run/rspamd/rspamd-milter.sock`, opendkim might be similar.
