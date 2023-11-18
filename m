From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Sat, 18 Nov 2023 18:12:20 +0000
Message-ID: <257525.rc1398250228@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1398250228
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/clevis.md b/nixos/modules/system/boot/clevis.md
> @@ -0,0 +1,49 @@
> [...]
> +
> +Secrets have to be created through the clevis command line. 3 types of policies are supported:
> +
> +1) TPM policies
> +
> +Secrets are binded against the presence of a TPM2 device, for example:
> +```
> +echo hi | clevis encrypt tpm2 '{}' > hi.jwe

This file is encrypted and therefore safe to store in the Nix store. Is that right? Would appreciate a line in the documentation confirming that's the case.
