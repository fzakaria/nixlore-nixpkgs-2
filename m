From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: Request credentials only for selected pools
Date: Sun, 19 Jul 2020 22:22:34 +0000
Message-ID: <93395.rc456962631@nixpkgs.nixlore.dev>
In-Reply-To: <93395.rc456763865@nixpkgs.nixlore.dev>
References: <93395@nixpkgs.nixlore.dev> <93395.rc456763865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93395#discussion_r456962631
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -517,9 +522,18 @@ in
> [...]
> +                    (${if isBool cfgZfs.requestEncryptionCredentials
> +                       then "" # requestEncryptionCredentials was true, so we loop over all (we insert no check)
> +                       else ''
> +                         if ! echo '${concatStringsSep cfgZfs.requestEncryptionCredentials "\n"}' | grep -qx "$ds"; then
> +                           continue
> +                         fi
> +                       ''}
> +                    case "$kl" in

I have tested this in a VM with one extra pool and it works well.  I've also had a look at `nixos/tests/zfs.nix`, whether there is an easy way to test this functionality but it doesn't look like it is possible to perform reboots of the test VMs.
