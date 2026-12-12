From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: run bcachefs-mount-generator in the initrd
Date: Sat, 12 Dec 2026 21:51:52 +0000
Message-ID: <578221.rc4900829158@nixpkgs.nixlore.dev>
In-Reply-To: <578221.patch.6d80664ae6ec@nixpkgs.nixlore.dev>
References: <578221@nixpkgs.nixlore.dev> <578221.patch.6d80664ae6ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578221#discussion_r4900829158
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -1663,6 +1663,18 @@ in
> [...]
> +
> +    extraConfig = ''
> +      testing.initrdBackdoor = true;
> +    '';
> +
> +    # bcachefs-mount-generator must have lifted the mount timeout of the root.
> +    postBootCommands = ''
> +      target.wait_for_unit("sysroot.mount")

Nit: you probably don't need to wait for `sysroot.mount` to succeed, only for the generators to succeed. I think that the generators are run before reading any unit so a very early unit could also work here. There's also `initrd-root-device.target` could be nice because I think it means that the root device should be ready to be mounted by starting `sysroot.mount` (in fact, the `bootup` man page shows it right before `sysroot.mount`)
