From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Sat, 18 Nov 2023 18:16:12 +0000
Message-ID: <257525.rc1398250594@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1398250594
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/clevis.nix b/nixos/modules/system/boot/clevis.nix
> @@ -0,0 +1,107 @@
> [...]
> +    };
> +
> +    boot.initrd.clevis.devices = mkOption {
> +      description = "Encrypted devices that need to be unlocked at boot using Clevis";
> +      default = { };
> +      type = types.attrsOf (types.submodule ({
> +        options.secretFile = mkOption {
> +          description = lib.mdDoc "Clevis JWE secret file used to decrypt the device at boot";

Describing the "JWE secret file" makes it sound like the JWE is a secret itself. As I understand it from the documentation above, that's not the case. Suggest:

> Clevis JWE  file used to decrypt the device at boot, in concert with the chosen pin (one of TPM2, Tang server, or SSS).
