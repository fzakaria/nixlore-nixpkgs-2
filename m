From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: create backupDir using tmpfiles.d
Date: Sun, 15 Oct 2023 07:01:45 +0000
Message-ID: <259849.rc1359796660@nixpkgs.nixlore.dev>
In-Reply-To: <259849.rc1359666136@nixpkgs.nixlore.dev>
References: <259849@nixpkgs.nixlore.dev> <259849.rc1359666136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259849#discussion_r1359796660
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -235,6 +236,10 @@ in {
>        };
>        wantedBy = [ "multi-user.target" ];
>      };
> +
> +    systemd.tmpfiles.rules = optional (cfg.backupDir != null) ''

I can see that both `lib.optional` and `lib.mkIf` are used throughout nixpkgs. Not sure which one would be preferred, though.

https://github.com/NixOS/nixpkgs/blob/f320b0d46ee33f521f50d7c6885605714210e5c9/nixos/modules/virtualisation/qemu-vm.nix#L1009

https://github.com/NixOS/nixpkgs/blob/f320b0d46ee33f521f50d7c6885605714210e5c9/nixos/modules/system/boot/tmp.nix#L67
