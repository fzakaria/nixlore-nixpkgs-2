From: "dkjii-g" <dkjii-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Booting form LVM/LUKS fails with "failed to alloc_cipher" and "crypt: unknown target type" after upgrade
Date: Thu, 30 Sep 2021 23:38:03 +0000
Message-ID: <124902.c931780345@nixpkgs.nixlore.dev>
In-Reply-To: <124902@nixpkgs.nixlore.dev>
References: <124902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124902#issuecomment-931780345
X-GitHub-Login: dkjii-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I should have been clear.
> 
> Effectively, in your `configuration.nix` have `boot.initrd.availableKernelModules = [ "encrypted_keys" ]`.

This did not work for me, but using `boot.initrd.availableKernelModules = [ "cbc" "hmac" "sha256" "rng" "aes" "encrypted_keys" ]` did. I'm not using CBC cipher so it might be something internal. ENCRYPTED_KEYS selects all of those so this is why setting it to Y fixes it, but not m.

modules-closure uses modprobe --show-depends which doesn't find any of these.

FYI, using luks1 instead of luks2 formatting did not fix the issue either.
