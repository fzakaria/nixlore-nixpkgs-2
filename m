From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Booting form LVM/LUKS fails with "failed to alloc_cipher" and "crypt: unknown target type" after upgrade
Date: Thu, 08 Jul 2021 09:31:08 +0000
Message-ID: <124902.c876286759@nixpkgs.nixlore.dev>
In-Reply-To: <124902@nixpkgs.nixlore.dev>
References: <124902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124902#issuecomment-876286759
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you are running an unmodified kernel. I also checked via doing `nix-build -A linuxPackages_5_10.kernel` and `grep encrypted ./result/lib/modules/5.10.47/modules.order`. Which returned, `kernel/security/keys/encrypted-keys/encrypted-keys.ko`. Which means nixpkgs definitely does include the module by default and adding `encrypted_keys` to the list in luksroot.nix should just work. Not sure why it was unset on my system, sorry. Do you want to do the PR for the luksroot.nix changes?

Someone else should also confirm that adding `encrypted_keys` to the list in luksroot.nix works for them, without the kernel config patch. Just so it is known it works for everyone else too.
