From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postfix: systemd sandbox
Date: Fri, 17 Jul 2020 10:29:25 +0000
Message-ID: <93305.rc456359761@nixpkgs.nixlore.dev>
In-Reply-To: <93305.rc456171877@nixpkgs.nixlore.dev>
References: <93305@nixpkgs.nixlore.dev> <93305.rc456171877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93305#discussion_r456359761
X-GitHub-Login: aanderse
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

I would suggest you don't put this behind an option - don't include it at all. It isn't a reasonable default for a mail server. Add documentation so users who can and wish to will know how to add it.
