From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: Request credentials only for selected pools
Date: Tue, 21 Jul 2020 07:39:13 +0000
Message-ID: <93395.rc457898108@nixpkgs.nixlore.dev>
In-Reply-To: <93395.patch.fc4ea9ecbad9@nixpkgs.nixlore.dev>
References: <93395@nixpkgs.nixlore.dev> <93395.patch.fc4ea9ecbad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93395#discussion_r457898108
X-GitHub-Login: hmenke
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

I just realized another corner case that I have fixed now.  We need the `-F` flag for `grep` to not interpret the string as a regex because we only want exact matches.  It is unlikely that users have `.` or other special characters in their dataset names, but they are [allowed by ZFS](https://docs.oracle.com/cd/E26505_01/html/E37384/gbcpt.html) and we should account for that.
