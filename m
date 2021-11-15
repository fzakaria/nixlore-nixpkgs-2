From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot: added requiresPin option for fido2luks
Date: Mon, 15 Nov 2021 12:31:19 +0000
Message-ID: <143981.rc749284635@nixpkgs.nixlore.dev>
In-Reply-To: <143981.rc739812491@nixpkgs.nixlore.dev>
References: <143981@nixpkgs.nixlore.dev> <143981.rc739812491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143981#discussion_r749284635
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

I don't know if it is an issue or not but usually tmp files have no predictable names to account for parallism and other processes.
