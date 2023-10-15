From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: create backupDir using tmpfiles.d
Date: Sun, 15 Oct 2023 21:40:07 +0000
Message-ID: <259849.rc1359954673@nixpkgs.nixlore.dev>
In-Reply-To: <259849.rc1359666136@nixpkgs.nixlore.dev>
References: <259849@nixpkgs.nixlore.dev> <259849.rc1359666136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259849#discussion_r1359954673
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

I think the only difference is that lib.optional returns an empty array on false which is sometimes not desired because it creates the attr path.
