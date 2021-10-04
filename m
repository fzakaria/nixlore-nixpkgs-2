From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot: add 'graceful' configuration option
Date: Mon, 04 Oct 2021 09:02:10 +0000
Message-ID: <140278.rc721172305@nixpkgs.nixlore.dev>
In-Reply-To: <140278.patch.7bd84b668501@nixpkgs.nixlore.dev>
References: <140278@nixpkgs.nixlore.dev> <140278.patch.7bd84b668501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140278#discussion_r721172305
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -126,6 +126,19 @@ in {
> [...]
> +      default = false;
> +
> +      type = types.bool;
> +
> +      description = ''
> +        Ignore errors during random seed operations. This can serve as a workaround
> +        for systems on which the <literal>LoaderSystemToken</literal> EFI variable
> +        is not writable, without disabling EFI variable access globally.

What about something like

> Invoke `bootctl` with the `--graceful` option, which Ignores failure when the EFI System Partition cannot be found, or when EFI variables cannot be written. Currently only applies to random seed operations.

Maybe we should also add a warning that this can cause your system to be not bootable - Let's say if you missed adding the ESP, `bootctl` will stop complaining now.
