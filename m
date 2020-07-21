From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: Request credentials only for selected pools
Date: Tue, 21 Jul 2020 10:53:25 +0000
Message-ID: <93395.rc458008728@nixpkgs.nixlore.dev>
In-Reply-To: <93395.rc456763865@nixpkgs.nixlore.dev>
References: <93395@nixpkgs.nixlore.dev> <93395.rc456763865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93395#discussion_r458008728
X-GitHub-Login: Mic92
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

It is actually possible https://github.com/NixOS/nixpkgs/blob/55079328c219fb53f3120a34fdba3a80d3be601b/nixos/tests/consul.nix#L161 

Do you want to implement that?
