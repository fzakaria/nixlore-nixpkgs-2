From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: Delegate permissions to parent dataset if target is missing
Date: Sun, 26 Sep 2021 15:05:46 +0000
Message-ID: <138742.rc716217546@nixpkgs.nixlore.dev>
In-Reply-To: <138742.patch.f5f386d297f8@nixpkgs.nixlore.dev>
References: <138742@nixpkgs.nixlore.dev> <138742.patch.f5f386d297f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138742#discussion_r716217546
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -16,16 +16,67 @@ let
> [...]
> -  ];
> +  # Function to build "zfs allow" commands for the filesystems we've
> +  # delegated permissions to. It also checks if the target dataset
> +  # exists before delegating permissions, if it doesn't exist we
> +  # delegate it to the parent dataset. This should solve the case of
> +  # provisoning new datasets.
> +  buildAllowCommand = permissions: dataset: (
> +    "-+${toString (pkgs.writeShellScript "zfs-allow-${dataset}" ''

The `toString` is not necessary here, you can just use `"-+" + pkgs.writeShellScript ...`
