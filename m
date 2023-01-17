From: "elvetemedve" <elvetemedve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jackett: add Systemd sandboxing configuration
Date: Tue, 17 Jan 2023 13:45:52 +0000
Message-ID: <211096.rc1072227404@nixpkgs.nixlore.dev>
In-Reply-To: <211096.rc1071332498@nixpkgs.nixlore.dev>
References: <211096@nixpkgs.nixlore.dev> <211096.rc1071332498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211096#discussion_r1072227404
X-GitHub-Login: elvetemedve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jackett.nix b/nixos/modules/services/misc/jackett.nix
> @@ -60,6 +60,56 @@ in
> [...]
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        ProtectProc = "invisible";
> +        ProtectSystem = "strict";
> +        ReadWritePaths = [
> +          "${config.users.users.${cfg.user}.home}"
> +          "/tmp"

That's already there (see above). But `ProtectSystem = "strict"` makes the whole filesystem read-only, that's why I added `/tmp` here (Though not sure if `PrivateTmp` implicitly overrides `ProtectSystem` or not, I will check.).
