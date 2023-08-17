From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Added security to hardened.nix profile
Date: Thu, 17 Aug 2023 20:16:23 +0000
Message-ID: <248060.rc1297697318@nixpkgs.nixlore.dev>
In-Reply-To: <248060.rc1296576732@nixpkgs.nixlore.dev>
References: <248060@nixpkgs.nixlore.dev> <248060.rc1296576732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248060#discussion_r1297697318
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
> @@ -115,4 +114,8 @@ with lib;
> [...]
>    boot.kernel.sysctl."net.ipv4.conf.all.send_redirects" = mkDefault false;
>    boot.kernel.sysctl."net.ipv4.conf.default.send_redirects" = mkDefault false;
> -}
> +  # Disabling this so  an attacker cannot gain root access by passing init=/bin/sh as a kernel parameter.
> +  boot.loader.systemd-boot.editor = false;
> +  # Coredump gives infomation (sometimes sensitive) during crash, it also slows down the system.
> +  systemd.coredump.enable = false; 
> +}

Hi, sure thing.

When editing the file some spaces (' ') were left after the '}' but before the end of the line.

Those are trailing spaces.

The CI checks failed due to those here: https://github.com/NixOS/nixpkgs/actions/runs/5884407981/job/15959064340?pr=248060

![image](https://github.com/NixOS/nixpkgs/assets/303897/03986923-c91a-4f1e-8c08-e01c5a6d658a)
