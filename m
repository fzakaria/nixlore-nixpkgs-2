From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Mon, 21 Mar 2022 03:08:22 +0000
Message-ID: <164943.rc830727258@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc830599165@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc830599165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r830727258
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng.nix b/pkgs/build-support/kernel/make-initrd-ng.nix
> @@ -0,0 +1,79 @@
> [...]
> +  # Some metadata on various compression programs, relevant to naming
> +  # the initramfs file and, if applicable, generating a u-boot image
> +  # from it.
> +  compressors = import ./initrd-compressor-meta.nix;
> +  # Get the basename of the actual compression program from the whole
> +  # compression command, for the purpose of guessing the u-boot
> +  # compression type and filename extension.
> +  compressorName = fullCommand: builtins.elemAt (builtins.match "([^ ]*/)?([^ ]+).*" fullCommand) 1;

@ckiee This was part of the stuff I just copied from the old make-initrd.nix, but I believe the difference is with examples like `/foo/bin/gzip -9`. With `baseNameOf`, you get `gzip -9`, but with this you get `gzip`.
