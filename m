From: "MOZGIII" <MOZGIII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jackett: add Systemd sandboxing configuration
Date: Sat, 15 Mar 2025 16:54:12 +0000
Message-ID: <211096.rc1997061780@nixpkgs.nixlore.dev>
In-Reply-To: <211096.rc1071330154@nixpkgs.nixlore.dev>
References: <211096@nixpkgs.nixlore.dev> <211096.rc1071330154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211096#discussion_r1997061780
X-GitHub-Login: MOZGIII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jackett.nix b/nixos/modules/services/misc/jackett.nix
> @@ -60,6 +60,56 @@ in
> [...]
> +        ProtectHostname = true;
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        ProtectProc = "invisible";
> +        ProtectSystem = "strict";
> +        ReadWritePaths = [
> +          "${config.users.users.${cfg.user}.home}"

This is incorrect, breaks when the custom user is used; `cfg.dataDir` is the right path here.
