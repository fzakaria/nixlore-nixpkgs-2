From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Sat, 18 Nov 2023 18:10:32 +0000
Message-ID: <257525.rc1398249989@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1398249989
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/clevis.md b/nixos/modules/system/boot/clevis.md
> @@ -0,0 +1,49 @@
> [...]
> +
> +In order to activate unattended decryption of a ressource at boot, enable the `clevis` module:
> +
> +```
> +boot.initrd.clevis.enable = true;
> +```
> +
> +Then, specify the device you want to decrypt using a given clevis secret. Clevis will automatically try to decrypt the device at boot and will fallback to interactive unlocking if the decryption policy is not respected.

"if the decryption policy is not respected" ... what does this mean? That the TPM no longer contains the pin? That the tang server is not accessible, perhaps due to no network devices detected or no network link?

Suggest something other than that word "respect" here. Perhaps "not successful".
