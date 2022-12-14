From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 251.8 -> 252.1
Date: Wed, 14 Dec 2022 14:47:00 +0000
Message-ID: <201558.c1351549842@nixpkgs.nixlore.dev>
In-Reply-To: <201558@nixpkgs.nixlore.dev>
References: <201558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201558#issuecomment-1351549842
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rolling back to sd-boot 251.7 (by running `bootctl install` with a version from there) fixed the boot, so I'm pretty certain it's the same regression. Instead of rebuilding my whole system, ll do the same with a 252.3 sd-boot and see if it's still working.

Regarding the error message: I assume the VM UEFI is a bit more chatty w.r.t. error messages than the real hardware.

Currently, inside the UTM machine, `/sys/firmware/efi/efivars/LoaderFirmware{Info,Type}*` shows `EDK II 1.00` and `UEFI 2.70`.

This will probably gives someone some clues about what UEFI implementation is running there.
