From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: create backupDir using tmpfiles.d
Date: Sat, 14 Oct 2023 22:35:12 +0000
Message-ID: <259849.rc1359666136@nixpkgs.nixlore.dev>
In-Reply-To: <259849.patch.4f70c901dc13@nixpkgs.nixlore.dev>
References: <259849@nixpkgs.nixlore.dev> <259849.patch.4f70c901dc13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259849#discussion_r1359666136
X-GitHub-Login: SuperSandro2000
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

Shouldn't this use mkIf? I am not sure
