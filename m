From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postfix: systemd sandbox
Date: Fri, 17 Jul 2020 01:43:58 +0000
Message-ID: <93305.rc456171877@nixpkgs.nixlore.dev>
In-Reply-To: <93305.patch.7b285fb877a7@nixpkgs.nixlore.dev>
References: <93305@nixpkgs.nixlore.dev> <93305.patch.7b285fb877a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93305#discussion_r456171877
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -719,45 +760,44 @@ in
> [...]
> +            MemoryDenyWriteExecute = true;
> +            NoNewPrivileges = true;
> +            PrivateDevices = true;
> +            PrivateMounts = true;
> +            PrivateTmp = true;
> +            ProtectClock = true;
> +            ProtectControlGroups = true;
> +            ProtectHome = true;

Won’t this break .forward, or delivering mail to a local user’s home directory?
