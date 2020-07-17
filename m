From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postfix: systemd sandbox
Date: Fri, 17 Jul 2020 08:49:13 +0000
Message-ID: <93305.rc456309169@nixpkgs.nixlore.dev>
In-Reply-To: <93305.rc456171877@nixpkgs.nixlore.dev>
References: <93305@nixpkgs.nixlore.dev> <93305.rc456171877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93305#discussion_r456309169
X-GitHub-Login: tnias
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

Yes. Replacing `ProtectHome=true` by `ReadOnlyPaths=/home` would allow to read .forward. For delivery to the home directory this has to be disabled entirely.

Should this be behind an option? If yes, how whould an option look like?
