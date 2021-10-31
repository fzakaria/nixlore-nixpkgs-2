From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot: added requiresPin option for fido2luks
Date: Sun, 31 Oct 2021 13:37:55 +0000
Message-ID: <143981.rc739812548@nixpkgs.nixlore.dev>
In-Reply-To: <143981.patch.b45b4b016027@nixpkgs.nixlore.dev>
References: <143981@nixpkgs.nixlore.dev> <143981.patch.b45b4b016027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143981#discussion_r739812548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -147,6 +147,11 @@ let
>             + optionalString dev.bypassWorkqueues " --perf-no_read_workqueue --perf-no_write_workqueue"
>             + optionalString (dev.header != null) " --header=${dev.header}";
>      cschange = "cryptsetup luksChangeKey ${dev.device} ${optionalString (dev.header != null) "--header=${dev.header}"}";
> +    fifo_tmp_fido_pin = "/dev/temporary_fido_pin";
> +    f2lopen = "fido2luks open ${dev.device} ${dev.name}"
> +              + " ${dev.fido2.credential}"
> +              + optionalString dev.fido2.requiresPin " --pin --pin-source ${fifo_tmp_fido_pin}"
> +              + " --await-dev ${toString dev.fido2.gracePeriod}";

```suggestion
    f2lopen = "fido2luks open ${dev.device} ${dev.name} ${dev.fido2.credential}"
      + optionalString dev.fido2.requiresPin " --pin --pin-source ${fifo_tmp_fido_pin}"
      + " --await-dev ${toString dev.fido2.gracePeriod}";
```
