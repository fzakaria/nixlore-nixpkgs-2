From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: generate BLS entries
Date: Mon, 23 Dec 2024 13:31:09 +0000
Message-ID: <95901.c2559716766@nixpkgs.nixlore.dev>
In-Reply-To: <95901@nixpkgs.nixlore.dev>
References: <95901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95901#issuecomment-2559716766
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it's been 4 years, install-grub.pl is still here and I'm still feeling the lack of boot loader entries. Even if the script will be ported to python (or whatever else) at some point, generating the boot loader entries is very simple and I'm sure this patch will not make that work any harded that already is. So, I'm going ahead with this.

I've rebased, added more tests and a release note. I'm now pretty confident that the implementation is correct.
Despite more systemd shenanigangs compared to 2020, I managed to get `systemctl kexec` working out of the box with GRUB, both EFI and non-EFI. The boot loader entries are generated using the bootspec, so they will match the ones produced by the systemd-boot module.

(unsurprisingly nixos-rebuild-install-bootloader times out: this test is completely insane.)
