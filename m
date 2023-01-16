From: "elvetemedve" <elvetemedve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jackett: add Systemd sandboxing configuration
Date: Mon, 16 Jan 2023 14:54:46 +0000
Message-ID: <211096.rc1071333305@nixpkgs.nixlore.dev>
In-Reply-To: <211096.patch.b3c825d1eff8@nixpkgs.nixlore.dev>
References: <211096@nixpkgs.nixlore.dev> <211096.patch.b3c825d1eff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211096#discussion_r1071333305
X-GitHub-Login: elvetemedve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jackett.nix b/nixos/modules/services/misc/jackett.nix
> @@ -60,6 +60,56 @@ in
> [...]
> +        ProtectProc = "invisible";
> +        ProtectSystem = "strict";
> +        ReadWritePaths = [
> +          "${config.users.users.${cfg.user}.home}"
> +          "/tmp"
> +        ];
> +        RemoveIPC = true;
> +        RestrictAddressFamilies = [

Allow network connection by both IPv4 and IPv6.
