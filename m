From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Booting form LVM/LUKS fails with "failed to alloc_cipher" and "crypt: unknown target type" after upgrade
Date: Sat, 30 Oct 2021 18:33:30 +0000
Message-ID: <124902.c955574597@nixpkgs.nixlore.dev>
In-Reply-To: <124902@nixpkgs.nixlore.dev>
References: <124902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124902#issuecomment-955574597
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, just wanted to write that i fell over the same issue, updating  `boot.initrd.availableKernelModules = [ "cbc" "hmac" "sha256" "rng" "aes" "encrypted_keys" .... ]` helped. I essentially mounted the operating system via live cd, updated my configuration and performed `nixos-install` with `NIX_PATH` set to the respective channel
