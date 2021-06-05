From: "ctem" <ctem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Booting form LVM/LUKS fails with "failed to alloc_cipher" and "crypt: unknown target type" after upgrade
Date: Sat, 05 Jun 2021 10:36:26 +0000
Message-ID: <124902.c855219773@nixpkgs.nixlore.dev>
In-Reply-To: <124902@nixpkgs.nixlore.dev>
References: <124902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124902#issuecomment-855219773
X-GitHub-Login: ctem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this after upgrading a 20.09 system to 21.05. It seems to be a kernel-related issue; using `linuxPackages_5_4` (the 20.09 default) with the same configuration, the upgraded system boots normally, but with `linuxPackages_5_10` (the 21.05 default), `linuxPackages_5_11`, and `linuxPackages_5_12`/`linuxPackages_latest`, it fails at Stage 1.

This is the first time I’ve encountered this on NixOS, but the error has been discussed on the Arch bug tracker since at least kernel 5.8.
