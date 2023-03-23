From: "artemislena" <artemislena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: use tmpfiles rules for repos
Date: Thu, 23 Mar 2023 13:55:32 +0000
Message-ID: <222635.rc1146239448@nixpkgs.nixlore.dev>
In-Reply-To: <222635.rc1145584350@nixpkgs.nixlore.dev>
References: <222635@nixpkgs.nixlore.dev> <222635.rc1145584350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222635#discussion_r1146239448
X-GitHub-Login: artemislena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -165,19 +165,8 @@ let
> [...]
> -      serviceConfig = {
> -        # The service's only task is to ensure that the specified path exists
> -        Type = "oneshot";
> -      };
> -      wantedBy = [ "multi-user.target" ];
> -    };
> +  mkRepoTmpfilesRule = cfg:
> +    "d ${cfg.path} 0700 ${cfg.user} ${cfg.group}";

L: Should uh, be fixed with the most recent commit? We uh, just put `${cfg.path}` in single quotes; that seems to works for filenames with spaces in them. (note: couldn't find any "official" way to do it in `man tmpfiles.d`)
