From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: use tmpfiles rules for repos
Date: Thu, 23 Mar 2023 15:16:52 +0000
Message-ID: <222635.rc1146358887@nixpkgs.nixlore.dev>
In-Reply-To: <222635.rc1145584350@nixpkgs.nixlore.dev>
References: <222635@nixpkgs.nixlore.dev> <222635.rc1145584350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222635#discussion_r1146358887
X-GitHub-Login: pennae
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

you know what, i give up

tmpfiles is a landmine, lets not use it until it's been fixed
