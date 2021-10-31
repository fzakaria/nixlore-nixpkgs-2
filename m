From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot: added requiresPin option for fido2luks
Date: Sun, 31 Oct 2021 13:38:25 +0000
Message-ID: <143981.rc739812608@nixpkgs.nixlore.dev>
In-Reply-To: <143981.patch.b45b4b016027@nixpkgs.nixlore.dev>
References: <143981@nixpkgs.nixlore.dev> <143981.patch.b45b4b016027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143981#discussion_r739812608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -430,9 +434,22 @@ let
> [...]
>            echo "Please move your mouse to create needed randomness."
> +        ''}
> +        ${if dev.fido2.requiresPin then ''
> +          mkfifo ${fifo_tmp_fido_pin}
> +          read -rsp "FIDO2 pin for ${dev.device}: " fido_pin
> +        '' else ''
> +          # Dont make a fifo queue or ask for pin since no pin entry is required
>          ''}

```suggestion
        ${lib.optionalString dev.fido2.requiresPin ''
          mkfifo ${fifo_tmp_fido_pin}
          read -rsp "FIDO2 pin for ${dev.device}: " fido_pin
        ''}
```
