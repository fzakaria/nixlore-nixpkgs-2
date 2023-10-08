From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add documentation on using FIDO2 tokens in systemd stage1
Date: Sun, 08 Oct 2023 21:20:15 +0000
Message-ID: <259773.rc1349778429@nixpkgs.nixlore.dev>
In-Reply-To: <259773.rc1349745736@nixpkgs.nixlore.dev>
References: <259773@nixpkgs.nixlore.dev> <259773.rc1349745736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259773#discussion_r1349778429
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/luks-file-systems.section.md b/nixos/doc/manual/configuration/luks-file-systems.section.md
> @@ -75,3 +79,37 @@ as [Trezor](https://trezor.io/).
> [...]
> +tokens.
> +
> +```nix
> +boot.initrd = {
> +  luks.devices.root = {
> +    crypttabExtraOpts = [ "fido2-device=auto" ];
> +    device = "/dev/sda2";
> +  };

If I remove the `crypttabExtraOpts` from `nixosTests.systemd-initrd-luks-fido2`, the test fails. I believe the option value is required. Maybe some other option added this value inside your configuration? Also, the manpage of `systemd-crypttab` specifies that this option needs to be set in crypttab. I don't see any other matches for the option in nixpkgs. This suggests that the option is not set otherwise.
