From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zfs: Ensure pool has datasets to decrypt
Date: Sat, 10 Dec 2022 03:11:28 +0000
Message-ID: <203171.rc1044953101@nixpkgs.nixlore.dev>
In-Reply-To: <203171.patch.51809df3028a@nixpkgs.nixlore.dev>
References: <203171@nixpkgs.nixlore.dev> <203171.patch.51809df3028a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203171#discussion_r1044953101
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
> @@ -24,96 +24,144 @@ let
> [...]
> +          };
>          };
> -        systemd.services.samba-smbd.serviceConfig.ExecStartPre =
> -          "${pkgs.coreutils}/bin/mkdir -m +t -p ${usersharePath}";
>  
> -        environment.systemPackages = [ pkgs.parted ];
> +        specialisation.encryption.configuration = {
> +          boot.zfs.requestEncryptionCredentials = ["automatic"];

Please use consistent formatting in newly-added code (you're using spaces in some arrays and not others, it seems).
