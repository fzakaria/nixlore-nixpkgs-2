From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot: add 'graceful' configuration option
Date: Thu, 07 Oct 2021 12:04:01 +0000
Message-ID: <140278.rc724114046@nixpkgs.nixlore.dev>
In-Reply-To: <140278.rc721172305@nixpkgs.nixlore.dev>
References: <140278@nixpkgs.nixlore.dev> <140278.rc721172305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140278#discussion_r724114046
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

My grief with this is that even upstream isn't happy with the name (https://github.com/systemd/systemd/pull/14083#discussion_r348703846), it was never changed, and it's semantics might still be in flux.

If we now add a NixOS option, and the underlying semantics there change, it's really problematic.

This probably shouldn't block introducing it, but we should probably at least add a note that this is somewhat squishy, and its meaning might change - causing unbootable systems…
