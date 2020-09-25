From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Fri, 25 Sep 2020 20:00:10 +0000
Message-ID: <98299.rc495203957@nixpkgs.nixlore.dev>
In-Reply-To: <98299.patch.7787fd2413c9@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev> <98299.patch.7787fd2413c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#discussion_r495203957
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -1,22 +1,57 @@
> [...]
> +# Mandatory dependencies
> +, libcap
> +, utillinux
> +, kbd
> +, kmod
> +
> +# Optional dependencies
> +, pam, cryptsetup, lvm2, audit, acl

We could/should probably add optional dependencies for `libp11-kit` and `libfido2` .  Both can be used to unlock systemd-homed partitions using your yubikey. which is one of the cool main features of homed.

The first one provides support to unlock using PKCS11, whilst the other uses the more modern FIDO2 protocol for crypto.   PKCS11 can be used on a wide variety of yubikeys and HSMs. Whilst FIDO2 is only supported on modern hardware tokens.


However this might potentially add an interesting cycle; as `libfido2` depends on `udev`.  So we might need to build `udev` with `  { libfido2 = null; }`
