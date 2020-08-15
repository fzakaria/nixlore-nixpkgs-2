From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: Request credentials only for selected pools
Date: Sat, 15 Aug 2020 08:18:16 +0000
Message-ID: <93395.rc470953383@nixpkgs.nixlore.dev>
In-Reply-To: <93395.rc457898108@nixpkgs.nixlore.dev>
References: <93395@nixpkgs.nixlore.dev> <93395.rc457898108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93395#discussion_r470953383
X-GitHub-Login: Mic92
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

After thinking a bit about it using `grep` here is the method that requires the least amount of code.
