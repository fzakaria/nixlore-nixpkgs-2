From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rspamd: add sandbox
Date: Thu, 30 Jul 2020 05:24:52 +0000
Message-ID: <93293.rc462742661@nixpkgs.nixlore.dev>
In-Reply-To: <93293.patch.3b6ef967f3ff@nixpkgs.nixlore.dev>
References: <93293@nixpkgs.nixlore.dev> <93293.patch.3b6ef967f3ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93293#discussion_r462742661
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -394,16 +394,43 @@ in
> [...]
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = "@system-service";
> +        UMask = "0077";
>        };
> -
> -      preStart = ''
> -        ${pkgs.coreutils}/bin/mkdir -p /var/lib/rspamd
> -        ${pkgs.coreutils}/bin/chown ${cfg.user}:${cfg.group} /var/lib/rspamd

I just applied to to my server but when upgrading. I noticed that some files
include `/var/lib/rspam/rspamd.sock` where still owned by root. It looks like `StateDirectory` is not applied recursively if `/var/lib/rspamd` is owned by `rspamd`.

I would add a ExecStartPre that with `mkIf versionOlder stateVersion "20.09"` that does

```
ExecStartPre = "+${pkgs.coreutils}/bin/chown -R ${cfg.user}:${cfg.group} /var/lib/rspamd";
```
