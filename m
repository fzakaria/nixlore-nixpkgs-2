From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: Request credentials only for selected pools
Date: Sat, 18 Jul 2020 08:23:48 +0000
Message-ID: <93395.rc456765505@nixpkgs.nixlore.dev>
In-Reply-To: <93395.patch.fc4ea9ecbad9@nixpkgs.nixlore.dev>
References: <93395@nixpkgs.nixlore.dev> <93395.patch.fc4ea9ecbad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93395#discussion_r456765505
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -517,9 +522,18 @@ in
> [...]
> -                    (case "$kl" in
> +                    (${if isBool cfgZfs.requestEncryptionCredentials
> +                       then "" # requestEncryptionCredentials was true, so we loop over all (we insert no check)
> +                       else ''
> +                         if ! echo '${concatStringsSep cfgZfs.requestEncryptionCredentials "\n"}' | grep -qx "$ds"; then
> +                           continue
> +                         fi
> +                       ''}

A bit more readable:
```suggestion
                    (${optionalString (!isBool) cfgZfs.requestEncryptionCredentials ''
                      if ! echo "${toString cfgZfs.requestEncryptionCredentials}" | grep -qx "$ds"; then
                        continue
                      fi
                    ''}
```
