From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postfix: systemd sandbox
Date: Thu, 13 Aug 2020 09:51:49 +0000
Message-ID: <93305.rc469834440@nixpkgs.nixlore.dev>
In-Reply-To: <93305.rc465557834@nixpkgs.nixlore.dev>
References: <93305@nixpkgs.nixlore.dev> <93305.rc465557834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93305#discussion_r469834440
X-GitHub-Login: nlewo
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

IIUC, the `full` value still allows RW accesses to `/run`. 
Also, I've run the nixos-mailserver tests (rspamd, opendkim, dovecot,...) on top of this patch and tests passed.
