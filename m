From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Tue, 19 Sep 2023 06:25:49 +0000
Message-ID: <236729.rc1329629870@nixpkgs.nixlore.dev>
In-Reply-To: <236729.patch.098dba42c16f@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev> <236729.patch.098dba42c16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#discussion_r1329629870
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -101,35 +48,17 @@ in
> [...]
> -      # Prevent key from being copied to store
> -      apply = mapNullable toString;
> +      type = types.nullOr types.str;
>        default = null;
>        description = lib.mdDoc ''
>          SSH private key file to use to login to the remote system. Can be
>          overridden in individual commands.
> +        The key is decrypted using `LoadCredentialEncrypted`

> The key file should be readable by `root` (only).
> Alternatively, it's (store) path may be prefixed with a credential name and colon, in which case the key is decrypted using `LoadCredentialEncrypted`.
