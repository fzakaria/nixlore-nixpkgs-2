From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB install fails with aarch64-efi target
Date: Wed, 06 Sep 2023 23:27:34 +0000
Message-ID: <222491.c1709253037@nixpkgs.nixlore.dev>
In-Reply-To: <222491@nixpkgs.nixlore.dev>
References: <222491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222491#issuecomment-1709253037
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have read the thread first... Click this if you want to hear some echo...
(After discussion in the matrix room...)

For
```
Died at /nix/store/an9ngv2vg95bdcy0ifsxlbkasprm4dcw-install-grub.pl line 586.
```
to be reached on 23.05, the `grub` value needs to be non-null/non-empty:

 - https://github.com/NixOS/nixpkgs/blob/4077a0e4ac3356222bc1f0a070af7939c3098535/nixos/modules/system/boot/loader/grub/install-grub.pl#L583-L586
 - https://github.com/NixOS/nixpkgs/blob/4077a0e4ac3356222bc1f0a070af7939c3098535/nixos/modules/system/boot/loader/grub/grub.nix#L18-L23

So `grub.device[s]` being different than `"nodev"`.
