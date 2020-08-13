From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: Request credentials only for selected pools
Date: Thu, 13 Aug 2020 10:03:57 +0000
Message-ID: <93395.rc469841372@nixpkgs.nixlore.dev>
In-Reply-To: <93395.rc457898108@nixpkgs.nixlore.dev>
References: <93395@nixpkgs.nixlore.dev> <93395.rc457898108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93395#discussion_r469841372
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -517,9 +522,16 @@ in
> [...]
> -                ${optionalString cfgZfs.requestEncryptionCredentials ''
> +                ${optionalString (if isBool cfgZfs.requestEncryptionCredentials
> +                                  then cfgZfs.requestEncryptionCredentials
> +                                  else cfgZfs.requestEncryptionCredentials != []) ''
>                    ${packages.zfsUser}/sbin/zfs list -rHo name,keylocation ${pool} | while IFS=$'\t' read ds kl; do
> -                    (case "$kl" in
> +                    (${optionalString (!isBool cfgZfs.requestEncryptionCredentials) ''
> +                         if ! echo '${concatStringsSep "\n" cfgZfs.requestEncryptionCredentials}' | grep -qFx "$ds"; then

I feel like this shouldn't be done with grep like this. Instead, it seems like we ought to have two different code blocks: One for if it's a bool, and one for if it's a list. If it's a bool, then use the old code. If it's a list, then pluck all the elements of the list whose names begin with `"${pool}/"` and put `load-key` commands for each of them. This can be done at Nix eval time without annoying bash-isms, and doesn't require regex'ing every dataset against every list element on boot.
