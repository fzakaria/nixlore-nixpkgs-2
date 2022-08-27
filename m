From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Support adding a list of credentials to fido2luks
Date: Sat, 27 Aug 2022 20:17:48 +0000
Message-ID: <188009.rc956619723@nixpkgs.nixlore.dev>
In-Reply-To: <188009.patch.5e4921013b19@nixpkgs.nixlore.dev>
References: <188009@nixpkgs.nixlore.dev> <188009.patch.5e4921013b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188009#discussion_r956619723
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -433,7 +433,11 @@ let
>            echo "Please move your mouse to create needed randomness."
>          ''}
>            echo "Waiting for your FIDO2 device..."
> -          fido2luks open${optionalString dev.allowDiscards " --allow-discards"} ${dev.device} ${dev.name} ${dev.fido2.credential} --await-dev ${toString dev.fido2.gracePeriod} --salt string:$passphrase
> +          ${if dev.fido2.credential != null then ''
> +            fido2luks open${optionalString dev.allowDiscards " --allow-discards"} ${dev.device} ${dev.name} ${dev.fido2.credential} --await-dev ${toString dev.fido2.gracePeriod} --salt string:$passphrase
> +          '' else ''
> +            fido2luks open${optionalString dev.allowDiscards " --allow-discards"} ${dev.device} ${dev.name} "${builtins.concatStringsSep "," dev.fido2.credentials}" --await-dev ${toString dev.fido2.gracePeriod} --salt string:$passphrase

Avoid copying the fido2luks statement
