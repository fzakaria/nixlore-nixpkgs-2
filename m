From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: Request credentials only for selected pools
Date: Sat, 18 Jul 2020 22:37:53 +0000
Message-ID: <93395.rc456834729@nixpkgs.nixlore.dev>
In-Reply-To: <93395.rc456765505@nixpkgs.nixlore.dev>
References: <93395@nixpkgs.nixlore.dev> <93395.rc456765505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93395#discussion_r456834729
X-GitHub-Login: hmenke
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

Thank you for the suggestion, however, the `concatStringsSep` is still necessary.  Otherwise a list like `[ "rpool/data/home" "rpool/data/persist" ]` will be flattened to `"rpool/data/home rpool/data/persist"` by `toString` and then `grep` will never match because the `-x` option is equivalent to being anchored on the line, i.e. `^pattern$'`.  So one possibility is:
```suggestion
                    (${optionalString (!isBool) cfgZfs.requestEncryptionCredentials ''
                         if ! echo "${concatStringsSep cfgZfs.requestEncryptionCredentials "\n"}" | grep -qx "$ds"; then
                           continue
                         fi
                       ''}
```
The other possibility is to match surrounding whitespace in `grep`:
```suggestion
                    (${optionalString (!isBool) cfgZfs.requestEncryptionCredentials ''
                         if ! echo " ${toString cfgZfs.requestEncryptionCredentials} " | grep -q " $ds "; then
                           continue
                         fi
                       ''}
```
