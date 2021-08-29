From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luks: automatic tpm unlocking
Date: Sun, 29 Aug 2021 18:25:26 +0000
Message-ID: <134577.c907843701@nixpkgs.nixlore.dev>
In-Reply-To: <134577@nixpkgs.nixlore.dev>
References: <134577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134577#issuecomment-907843701
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should introduce our own TPM LUKS way of doing things, especially considering we want to switch to systemd-in-initrd. If we can use systemd-cryptsetup to do most of this already today (and migrate to using it more natively later), we should.

Also, even without systemd in initrd, we can probably even make use of other (non-boot disks) being encrypted with keys stored in the TPM, similarly to how we already now support `systemd-cryptsetup`'s `/etc/crypttab`. See https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/systemd.nix#L154-L163, which exercises this feature.

If we're worried about regressions, we can probably even add a VM test for this, considering [QEMU does support emulating a TPM2](https://tpm2-software.github.io/2020/10/19/TPM2-Device-Emulation-With-QEMU.html).
