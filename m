From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot: added requiresPin option for fido2luks
Date: Sun, 31 Oct 2021 19:42:05 +0000
Message-ID: <143981.rc739867478@nixpkgs.nixlore.dev>
In-Reply-To: <143981.rc739812634@nixpkgs.nixlore.dev>
References: <143981@nixpkgs.nixlore.dev> <143981.rc739812634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143981#discussion_r739867478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -430,9 +434,22 @@ let
> [...]
> +          # Dont make a fifo queue or ask for pin since no pin entry is required
>          ''}
>            echo "Waiting for your FIDO2 device..."
> -          fido2luks open ${dev.device} ${dev.name} ${dev.fido2.credential} --await-dev ${toString dev.fido2.gracePeriod} --salt string:$passphrase
> +          ${f2lopen} --salt string:$passphrase &
> +          f2lopen_pid=$!
> +          echo -n $fido_pin > ${fifo_tmp_fido_pin}
> +          # Clean up after ourselves

It is very obvious that unset and rm clears up after you and obvious comments should be avoided.
