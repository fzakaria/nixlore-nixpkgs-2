From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot: add 'graceful' configuration option
Date: Mon, 11 Oct 2021 13:21:21 +0000
Message-ID: <140278.rc726112791@nixpkgs.nixlore.dev>
In-Reply-To: <140278.rc721172305@nixpkgs.nixlore.dev>
References: <140278@nixpkgs.nixlore.dev> <140278.rc721172305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140278#discussion_r726112791
X-GitHub-Login: ius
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

Upstream was probably right in that `--sloppy` might've been a better name. Wouldn't want people enabling this just because `graceful` sounds positive.

I pushed a new revision, adding a warning about only enabling this if systemd-boot fails to install & a small note on its volatile semantics. Let me know if this works for you.
