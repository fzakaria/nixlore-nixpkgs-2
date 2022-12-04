From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd.secrets of previous generations prevent to switch to new generation
Date: Sun, 04 Dec 2022 20:52:24 +0000
Message-ID: <114594.c1336514410@nixpkgs.nixlore.dev>
In-Reply-To: <114594@nixpkgs.nixlore.dev>
References: <114594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114594#issuecomment-1336514410
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is a bug here.

TLDR; The secrets are only named after the initrd, so if the initrd is unchanged, as install-grub.pl runs, it overwrites the secrets in turn with the secrets in the system corresponding oldest matching initrd name.

Profiles are added in a loop here:

https://github.com/NixOS/nixpkgs/blob/d47adb096e27c6d843d8242ad967114768aa64c4/nixos/modules/system/boot/loader/grub/install-grub.pl#L571

This appears to add generations in the most-recent-first order.

Then `addEntry` is responsible for creating a secrets for the profile, which it does by renaming onto `$initrdSecretsPath`.

https://github.com/NixOS/nixpkgs/blob/d47adb096e27c6d843d8242ad967114768aa64c4/nixos/modules/system/boot/loader/grub/install-grub.pl#L464

However, this path is only a function of the initrd name:

https://github.com/NixOS/nixpkgs/blob/d47adb096e27c6d843d8242ad967114768aa64c4/nixos/modules/system/boot/loader/grub/install-grub.pl#L454

Which is the base name of the `Cwd::abs_path`:

https://github.com/NixOS/nixpkgs/blob/d47adb096e27c6d843d8242ad967114768aa64c4/nixos/modules/system/boot/loader/grub/install-grub.pl#L449

Consequently, if the initrd is unchanged between generations, it looks to me as though the secrets will end up using the oldest version of the secrets available for that initrd.

Indeed if I look through my grub menu, that's what I see. When I change the secrets, I get a new `append-initrd-secrets`, but not a new `/boot/kernels/*-initrd-secrets`.
