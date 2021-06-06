From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: use private tmp for service unit
Date: Sun, 06 Jun 2021 17:50:05 +0000
Message-ID: <125865.rc646165382@nixpkgs.nixlore.dev>
In-Reply-To: <125865.patch.3bd1c64a5b17@nixpkgs.nixlore.dev>
References: <125865@nixpkgs.nixlore.dev> <125865.patch.3bd1c64a5b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125865#discussion_r646165382
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -251,6 +251,7 @@ in
>              RuntimeDirectory = "restic-backups-${name}";
>              CacheDirectory = "restic-backups-${name}";
>              CacheDirectoryMode = "0700";
> +            PrivateTmp = "yes";

Maybe use `PrivateTmp = true` here? When grepping through the tree, I see most modules use `true` rather then a string.
