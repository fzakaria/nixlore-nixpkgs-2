From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot: added requiresPin option for fido2luks
Date: Sun, 31 Oct 2021 19:41:22 +0000
Message-ID: <143981.rc739867378@nixpkgs.nixlore.dev>
In-Reply-To: <143981.rc739812491@nixpkgs.nixlore.dev>
References: <143981@nixpkgs.nixlore.dev> <143981.rc739812491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143981#discussion_r739867378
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

mktemp is mainly used to avoid collisions because you can always use globs to read the file anyway.

> However, wouldn't mktemp create a file on-disk and not in-memory?

Yes it would.
