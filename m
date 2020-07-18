From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rspamd: add sandbox
Date: Sat, 18 Jul 2020 06:15:43 +0000
Message-ID: <93293.rc456755688@nixpkgs.nixlore.dev>
In-Reply-To: <93293.patch.3b6ef967f3ff@nixpkgs.nixlore.dev>
References: <93293@nixpkgs.nixlore.dev> <93293.patch.3b6ef967f3ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93293#discussion_r456755688
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -394,16 +394,43 @@ in
> [...]
> +        ProtectHome = true;
> +        ProtectHostname = true;
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        ProtectSystem = "strict";
> +        RemoveIPC = true;
> +        RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX";

```suggestion
        RestrictAddressFamilies = ["AF_INET" "AF_INET6" "AF_UNIX"];
```
