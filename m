From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pkgsMusl.systemd: fix build for 250.4
Date: Mon, 28 Mar 2022 10:20:25 +0000
Message-ID: <165755.c1080468510@nixpkgs.nixlore.dev>
In-Reply-To: <165755@nixpkgs.nixlore.dev>
References: <165755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165755#issuecomment-1080468510
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmh, with this PR (39eee39fd9212d81387e4429223fbb8a7ef168b7) my drv now is `/nix/store/n0spz83536vqb036d2x2fn7pmmkwc0qz-systemd-250.4.drv`, and `/nix/store/a7ycpsqi9c9lgflhf6rc3yib5drqa74c-cryptsetup-2.4.3.drv` still fails to build:

```
❯ nix-build -A pkgsMusl.systemd --keep-going
these 2 derivations will be built:
  /nix/store/a7ycpsqi9c9lgflhf6rc3yib5drqa74c-cryptsetup-2.4.3.drv
  /nix/store/n0spz83536vqb036d2x2fn7pmmkwc0qz-systemd-250.4.drv
building '/nix/store/a7ycpsqi9c9lgflhf6rc3yib5drqa74c-cryptsetup-2.4.3.drv'...
unpacking sources
unpacking source archive /nix/store/vg85b3cr2b0wawnc2hmpfpj0nbwslwp8-cryptsetup-2.4.3.tar.xz
source root is cryptsetup-2.4.3
setting SOURCE_DATE_EPOCH to timestamp 1642065892 of file cryptsetup-2.4.3/po/zh_CN.po
patching sources
applying patch /nix/store/hdymmykwbxb2ardvfaszm8fzb8lz6hyk-disable-failing-tests.patch
patching file tests/blockwise-compat
Hunk #1 succeeded at 171 (offset 23 lines).
patching script interpreter paths in tests
tests/blockwise-compat: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/blockwise-compat.orig: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/run-all-symbols: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generate-symbols-list: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/ssh-plugin-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/bitlk-compat-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/valg-api.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/sh"
tests/valg.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/sh"
tests/integrity-compat-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/keyring-compat-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/keyring-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/device-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/luks2-integrity-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-invalid.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-wrong-backup-key-1.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-wrong-backup-key-0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-invalid-secondary.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-argon2-leftover-params.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-wrong-type.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-crypt-wrong-encryption.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-invalid-keyslots-size-c2.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-area-in-json-hdr-space-json0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-invalid-checksum-hdr1.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-128k-secondary.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-wrong-offset.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-missing-size.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-invalid-json-size-c0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-512k-secondary.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-invalid-json-size-c2.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-unknown-type.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-wrong-size-1.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-overlapping-areas-c1-json0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-64k.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-invalid-checksum-hdr0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-corrupted-hdr1-with-correct-chks.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-pbkdf2-leftover-params-0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-invalid-keyslots-size-c1.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-keyslot-too-many-digests.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-64k-inv-keyslots-size-c0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-corrupted-hdr0-with-correct-chks.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-1m.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-invalid-keyslots-size-c0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-non-null-bytes-beyond-json0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-1m-secondary.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-128k.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-correct-full-json0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-invalid-opening-char-json0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-wrong-size-0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-2m-secondary.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-pbkdf2-leftover-params-1.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-uint64-max-segment-size.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-keyslot-missing-digest.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-invalid-json-size-c1.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-crypt-missing-ivoffset.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-missing-type.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-256k.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-32k-secondary.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-overlapping-areas-c0-json0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-64k-inv-area-c0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-missing-keyslot-referenced-in-digest.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-crypt-missing-encryption.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-32k.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-16k-secondary.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-invalid-checksum-both-hdrs.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-crypt-wrong-sectorsize-1.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-uint64-overflow-segment-size.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-4m-secondary.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-missing-trailing-null-byte-json0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-missing-segment-referenced-in-digest.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-overlapping-areas-c2-json0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-two.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-crypt-wrong-sectorsize-0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-4m.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-crypt-wrong-ivoffset.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-uint64-signed-segment-size.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-missing-offset.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-crypt-wrong-sectorsize-2.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-2m.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-missing-keyslot-referenced-in-token.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-512k.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-invalid-object-type-json0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-crypt-missing-sectorsize.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-wrong-flags.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-64k-secondary.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-64k-inv-area-c1.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-wrong-size-2.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-segment-wrong-flags-element.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-metadata-size-256k-secondary.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/generators/generate-luks2-non-null-byte-beyond-json0.img.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/luks2-validation-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/luks1-compat-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/tcrypt-compat-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/luks2-reencryption-mangle-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/luks2-reencryption-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/reencryption-compat-test2: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/reencryption-compat-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/verity-compat-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/align-test2: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/password-hash-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/mode-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/discards-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/align-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/loopaes-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/compat-test2: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/compat-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/compat-test-args: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
tests/00modules-test: interpreter directive changed from "#!/bin/bash" to "/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash"
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
configuring
fixing libtool script ./ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/nzf5gxsaqx3qb1k59fmgk1yk5ibpi8b9-cryptsetup-2.4.3 --bindir=/nix/store/mh512x5n3wnxn2w1f8d6lv1wjnsa8dhy-cryptsetup-2.4.3-bin/bin --sbindir=/nix/store/mh512x5n3wnxn2w1f8d6lv1wjnsa8dhy-cryptsetup-2.4.3-bin/sbin --includedir=/nix/store/qm1ia81a47h35a74yzsdv0mwkp4945ya-cryptsetup-2.4.3-dev/include --oldincludedir=/nix/store/qm1ia81a47h35a74yzsdv0mwkp4945ya-cryptsetup-2.4.3-dev/include --mandir=/nix/store/4bsdzb3g0dhkvx1ndax8dc9m9dxpvwxx-cryptsetup-2.4.3-man/share/man --infodir=/nix/store/mh512x5n3wnxn2w1f8d6lv1wjnsa8dhy-cryptsetup-2.4.3-bin/share/info --docdir=/nix/store/nzf5gxsaqx3qb1k59fmgk1yk5ibpi8b9-cryptsetup-2.4.3/share/doc/cryptsetup --libdir=/nix/store/nzf5gxsaqx3qb1k59fmgk1yk5ibpi8b9-cryptsetup-2.4.3/lib --libexecdir=/nix/store/nzf5gxsaqx3qb1k59fmgk1yk5ibpi8b9-cryptsetup-2.4.3/libexec --localedir=/nix/store/nzf5gxsaqx3qb1k59fmgk1yk5ibpi8b9-cryptsetup-2.4.3/share/locale --enable-cryptsetup-reencrypt --with-crypto_backend=openssl --disable-ssh-token
checking whether make supports nested variables... yes
checking for a BSD-compatible install... /nix/store/ibirvk0p9qfq3a1zc1ixq0q70m4c3wnz-coreutils-9.0/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/ibirvk0p9qfq3a1zc1ixq0q70m4c3wnz-coreutils-9.0/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking build system type... x86_64-pc-linux-musl
checking host system type... x86_64-pc-linux-musl
checking whether make supports the include directive... yes (GNU style)
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking whether gcc understands -c and -o together... yes
checking dependency style of gcc... none
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for wchar.h... yes
checking for minix/config.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking whether _XOPEN_SOURCE should be defined... no
checking for gcc... (cached) gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to enable C11 features... (cached) none needed
checking whether gcc understands -c and -o together... (cached) yes
checking dependency style of gcc... (cached) none
checking how to run the C preprocessor... gcc -E
checking whether make sets $(MAKE)... (cached) yes
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/v3nz3dm9d4dw9sjwmdrgri60bfr6hd2p-gnused-4.8/bin/sed
checking for grep that handles long lines and -e... /nix/store/i2bjr55wr02r79rvv2j3gxqajvp5fxa3-gnugrep-3.7/bin/grep
checking for egrep... /nix/store/i2bjr55wr02r79rvv2j3gxqajvp5fxa3-gnugrep-3.7/bin/grep -E
checking for fgrep... /nix/store/i2bjr55wr02r79rvv2j3gxqajvp5fxa3-gnugrep-3.7/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 32768
checking how to convert x86_64-pc-linux-musl file names to x86_64-pc-linux-musl format... func_convert_file_noop
checking how to convert x86_64-pc-linux-musl file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/ibirvk0p9qfq3a1zc1ixq0q70m4c3wnz-coreutils-9.0/bin/dd
checking how to truncate binary pipes... /nix/store/ibirvk0p9qfq3a1zc1ixq0q70m4c3wnz-coreutils-9.0/bin/dd bs=4096 count=1
./configure: line 8883: /usr/bin/file: No such file or directory
checking for mt... no
checking if : is a manifest tool... no
checking for dlfcn.h... yes
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld) supports shared libraries... /nix/store/mg6p7zdn35qjc9zx7cjfd2v7yijnnfnx-binutils-2.35.2/bin/ld: cannot find -lgcc_s
yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking pkg-config is at least version 0.9.0... yes
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for shared library run path origin... done
checking for iconv... yes
checking for working iconv... yes
checking for iconv declaration... 
         extern size_t iconv (iconv_t cd, char * *inbuf, size_t *inbytesleft, char * *outbuf, size_t *outbytesleft);
checking for C/C++ restrict keyword... __restrict__
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for fcntl.h... yes
checking for malloc.h... yes
checking for inttypes.h... (cached) yes
checking for sys/ioctl.h... yes
checking for sys/mman.h... yes
checking for sys/sysmacros.h... yes
checking for sys/statvfs.h... yes
checking for ctype.h... yes
checking for unistd.h... (cached) yes
checking for locale.h... yes
checking for byteswap.h... yes
checking for endian.h... yes
checking for stdint.h... (cached) yes
checking for gcc options needed to detect all undeclared functions... none needed
checking whether O_CLOEXEC is declared... yes
checking for uuid/uuid.h... yes
checking for libdevmapper.h... yes
checking for linux/keyctl.h... yes
checking whether __NR_add_key is declared... yes
checking whether __NR_keyctl is declared... yes
checking whether __NR_request_key is declared... yes
checking for key_serial_t... no
checking for uuid_clear in -luuid... yes
checking for library containing clock_gettime... none required
checking for posix_memalign... yes
checking for clock_gettime... yes
checking for posix_fallocate... yes
checking for explicit_bzero... yes
checking for an ANSI C-conforming const... yes
checking whether byte ordering is bigendian... no
checking for off_t... yes
checking for special C compiler options needed for large files... no
checking for _FILE_OFFSET_BITS value needed for large files... no
checking for _LARGEFILE_SOURCE value needed for large files... no
checking whether gcc needs -traditional... no
checking whether strerror_r is declared... yes
checking whether strerror_r returns char *... no
checking for library containing dlsym... none required
checking for dlvsym... no
checking whether NLS is requested... yes
checking for msgfmt... no
checking for gmsgfmt... :
checking for xgettext... no
checking for msgmerge... no
checking for CFPreferencesCopyAppValue... no
checking for CFLocaleCopyCurrent... no
checking for GNU gettext in libc... no
checking for iconv... (cached) yes
checking for working iconv... (cached) yes
checking for GNU gettext in libintl... no
checking whether to use NLS... no
checking for poptConfigFileToString in -lpopt... yes
checking for devmapper >= 1.02.03... yes
checking whether dm_task_secure_data is declared... yes
checking whether dm_task_retry_remove is declared... yes
checking whether dm_task_deferred_remove is declared... yes
checking whether dm_device_has_mounted_fs is declared... yes
checking whether dm_device_has_holders is declared... yes
checking whether dm_device_get_name is declared... yes
checking whether DM_DEVICE_GET_TARGET_VERSION is declared... yes
checking whether DM_UDEV_DISABLE_DISK_RULES_FLAG is declared... yes
checking for json-c... yes
checking whether json_object_object_add_ex is declared... yes
checking whether json_object_deep_copy is declared... yes
checking for linux/if_alg.h... yes
checking for openssl >= 0.9.8... yes
configure: WARNING: Argon2 bundled (slow) reference implementation will be used, please consider to use system library with --enable-libargon2.
checking for blkid... yes
checking for blkid/blkid.h... yes
checking whether blkid_do_wipe is declared... yes
checking whether blkid_probe_step_back is declared... yes
checking whether blkid_reset_probe is declared... yes
checking whether blkid_probe_set_device is declared... yes
checking whether blkid_probe_filter_superblocks_type is declared... yes
checking whether blkid_do_safeprobe is declared... yes
checking whether blkid_do_probe is declared... yes
checking whether blkid_probe_lookup_value is declared... yes
checking for systemd tmpfiles config directory... no
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating lib/libcryptsetup.pc
config.status: creating po/Makefile.in
config.status: creating scripts/cryptsetup.conf
config.status: creating tests/Makefile
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
config.status: executing po-directories commands
config.status: creating po/POTFILES
config.status: creating po/Makefile
building
build flags: SHELL=/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash
make  all-recursive
make[1]: Entering directory '/build/cryptsetup-2.4.3'
Making all in po
make[2]: Entering directory '/build/cryptsetup-2.4.3/po'
make[2]: Nothing to be done for 'all'.
make[2]: Leaving directory '/build/cryptsetup-2.4.3/po'
Making all in tests
make[2]: Entering directory '/build/cryptsetup-2.4.3/tests'
./generate-symbols-list ../lib/libcryptsetup.sym > ./test-symbols-list.h
make  all-am
make[3]: Entering directory '/build/cryptsetup-2.4.3/tests'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/cryptsetup-2.4.3/tests'
make[2]: Leaving directory '/build/cryptsetup-2.4.3/tests'
make[2]: Entering directory '/build/cryptsetup-2.4.3'
  CC       lib/utils_crypt.o
  CC       lib/utils_loop.o
  CC       lib/utils_io.o
  CC       lib/utils_blkid.o
  CC       src/utils_args.o
  CC       src/utils_tools.o
  CC       src/utils_password.o
  CC       src/utils_luks2.o
  CC       src/utils_blockdev.o
  CC       src/cryptsetup.o
  CC       lib/libcryptsetup_la-setup.lo
  CC       lib/libcryptsetup_la-utils.lo
  CC       lib/libcryptsetup_la-utils_benchmark.lo
  CC       lib/libcryptsetup_la-utils_crypt.lo
  CC       lib/libcryptsetup_la-utils_loop.lo
  CC       lib/libcryptsetup_la-utils_devpath.lo
  CC       lib/libcryptsetup_la-utils_wipe.lo
  CC       lib/libcryptsetup_la-utils_fips.lo
  CC       lib/libcryptsetup_la-utils_device.lo
  CC       lib/libcryptsetup_la-utils_keyring.lo
  CC       lib/libcryptsetup_la-utils_device_locking.lo
  CC       lib/libcryptsetup_la-utils_pbkdf.lo
  CC       lib/libcryptsetup_la-utils_safe_memory.lo
  CC       lib/libcryptsetup_la-utils_storage_wrappers.lo
  CC       lib/libcryptsetup_la-libdevmapper.lo
  CC       lib/libcryptsetup_la-volumekey.lo
  CC       lib/libcryptsetup_la-random.lo
  CC       lib/libcryptsetup_la-crypt_plain.lo
  CC       lib/libcryptsetup_la-base64.lo
  CC       lib/integrity/libcryptsetup_la-integrity.lo
  CC       lib/loopaes/libcryptsetup_la-loopaes.lo
  CC       lib/tcrypt/libcryptsetup_la-tcrypt.lo
  CC       lib/luks1/libcryptsetup_la-af.lo
  CC       lib/luks1/libcryptsetup_la-keyencryption.lo
  CC       lib/luks1/libcryptsetup_la-keymanage.lo
  CC       lib/verity/libcryptsetup_la-verity_hash.lo
  CC       lib/verity/libcryptsetup_la-verity_fec.lo
  CC       lib/verity/libcryptsetup_la-verity.lo
  CC       lib/verity/libcryptsetup_la-rs_encode_char.lo
  CC       lib/verity/libcryptsetup_la-rs_decode_char.lo
  CC       lib/luks2/libcryptsetup_la-luks2_disk_metadata.lo
  CC       lib/luks2/libcryptsetup_la-luks2_json_format.lo
  CC       lib/luks2/libcryptsetup_la-luks2_json_metadata.lo
  CC       lib/luks2/libcryptsetup_la-luks2_luks1_convert.lo
  CC       lib/luks2/libcryptsetup_la-luks2_digest.lo
  CC       lib/luks2/libcryptsetup_la-luks2_digest_pbkdf2.lo
  CC       lib/luks2/libcryptsetup_la-luks2_keyslot.lo
  CC       lib/luks2/libcryptsetup_la-luks2_keyslot_luks2.lo
  CC       lib/luks2/libcryptsetup_la-luks2_keyslot_reenc.lo
  CC       lib/luks2/libcryptsetup_la-luks2_reencrypt.lo
  CC       lib/luks2/libcryptsetup_la-luks2_reencrypt_digest.lo
  CC       lib/luks2/libcryptsetup_la-luks2_segment.lo
  CC       lib/luks2/libcryptsetup_la-luks2_token_keyring.lo
  CC       lib/luks2/libcryptsetup_la-luks2_token.lo
  CC       lib/libcryptsetup_la-utils_blkid.lo
  CC       lib/bitlk/libcryptsetup_la-bitlk.lo
  CC       lib/libutils_io_la-utils_io.lo
  CCLD     libutils_io.la
  CC       lib/crypto_backend/libcrypto_backend_la-crypto_cipher_kernel.lo
  CC       lib/crypto_backend/libcrypto_backend_la-crypto_storage.lo
  CC       lib/crypto_backend/libcrypto_backend_la-pbkdf_check.lo
  CC       lib/crypto_backend/libcrypto_backend_la-crc32.lo
  CC       lib/crypto_backend/libcrypto_backend_la-argon2_generic.lo
  CC       lib/crypto_backend/libcrypto_backend_la-cipher_generic.lo
  CC       lib/crypto_backend/libcrypto_backend_la-cipher_check.lo
  CC       lib/crypto_backend/libcrypto_backend_la-crypto_openssl.lo
  CC       lib/crypto_backend/argon2/blake2/libargon2_la-blake2b.lo
  CC       lib/crypto_backend/argon2/libargon2_la-argon2.lo
  CC       lib/crypto_backend/argon2/libargon2_la-core.lo
  CC       lib/crypto_backend/argon2/libargon2_la-encoding.lo
  CC       lib/crypto_backend/argon2/libargon2_la-thread.lo
  CC       lib/crypto_backend/argon2/libargon2_la-ref.lo
  CCLD     libargon2.la
  CCLD     libcrypto_backend.la
  CCLD     libcryptsetup.la
  CCLD     cryptsetup
  CC       src/veritysetup.o
  CCLD     veritysetup
  CC       src/integritysetup.o
  CCLD     integritysetup
  CC       src/cryptsetup_reencrypt.o
  CCLD     cryptsetup-reencrypt
make[2]: Leaving directory '/build/cryptsetup-2.4.3'
make[1]: Leaving directory '/build/cryptsetup-2.4.3'
running tests
check flags: SHELL=/nix/store/a8k5dws56pb3l2nfbzk8filhsyvcqnfn-bash-5.1-p16/bin/bash VERBOSE=y check
Making check in po
make[1]: Entering directory '/build/cryptsetup-2.4.3/po'
make[1]: Nothing to be done for 'check'.
make[1]: Leaving directory '/build/cryptsetup-2.4.3/po'
Making check in tests
make[1]: Entering directory '/build/cryptsetup-2.4.3/tests'
make  check-am
make[2]: Entering directory '/build/cryptsetup-2.4.3/tests'
make  api-test api-test-2 differ vectors-test unit-utils-io all-symbols-test
make[3]: Entering directory '/build/cryptsetup-2.4.3/tests'
  CC       api_test-api-test.o
  CC       api_test-test_utils.o
  CCLD     api-test
  CC       api_test_2-api-test-2.o
  CC       api_test_2-test_utils.o
  CCLD     api-test-2
  CC       differ-differ.o
  CCLD     differ
  CC       vectors_test-crypto-vectors.o
  CCLD     vectors-test
  CC       unit_utils_io-unit-utils-io.o
  CCLD     unit-utils-io
  CC       all_symbols_test-all-symbols-test.o
  CCLD     all-symbols-test
make[3]: Leaving directory '/build/cryptsetup-2.4.3/tests'
make  check-TESTS
make[3]: Entering directory '/build/cryptsetup-2.4.3/tests'
Cryptsetup test environment (Mon Mar 28 10:19:05 UTC 2022)
Linux localhost 5.16.11 #1-NixOS SMP PREEMPT Wed Feb 23 11:06:08 UTC 2022 x86_64 GNU/Linux
Memory
./00modules-test: line 26: free: command not found
../cryptsetup 2.4.3
../veritysetup 2.4.3
../integritysetup 2.4.3
../cryptsetup-reencrypt 2.4.3
Cryptsetup defaults:
Default compiled-in metadata format is LUKS2 (for luksFormat action).

LUKS2 external token plugin support is compiled-in.
LUKS2 external token plugin path: /nix/store/nzf5gxsaqx3qb1k59fmgk1yk5ibpi8b9-cryptsetup-2.4.3/lib/cryptsetup.

Default compiled-in key and passphrase parameters:
        Maximum keyfile size: 8192kB, Maximum interactive passphrase length 512 (characters)
Default PBKDF for LUKS1: pbkdf2, iteration time: 2000 (ms)
Default PBKDF for LUKS2: argon2id
        Iteration time: 2000, Memory required: 1048576kB, Parallel threads: 4

Default compiled-in device cipher parameters:
        loop-AES: aes, Key 256 bits
        plain: aes-cbc-essiv:sha256, Key: 256 bits, Password hashing: ripemd160
        LUKS: aes-xts-plain64, Key: 256 bits, LUKS header hashing: sha256, RNG: /dev/urandom
        LUKS: Default keysize with XTS mode (two internal keys) will be doubled.
SKIP: 00modules-test
You must be root to run this test.
SKIP: api-test
You must be root to run this test.
SKIP: api-test-2
[1] Current state
PASS: compat-test-args
CASE: Image in file tests (root capabilities not required)
[1] format
[2] open
[3] add key
[4] change key
[5] remove key
[6] kill slot
[7] header backup
FAILED backtrace:
276 ./compat-test
FAIL: compat-test
WARNING: You must be root to run this test, test skipped.
SKIP: compat-test2
WARNING: You must be root to run this test, test skipped.
SKIP: loopaes-test
WARNING: You must be root to run this test, test skipped.
SKIP: align-test
WARNING: You must be root to run this test, test skipped.
SKIP: align-test2
WARNING: You must be root to run this test, test skipped.
SKIP: discards-test
WARNING: You must be root to run this test, test skipped.
SKIP: mode-test
WARNING: You must be root to run this test, test skipped.
SKIP: password-hash-test
WARNING: lsblk tool required.
Test skipped.
SKIP: tcrypt-compat-test
WARNING: lsblk tool required.
Test skipped.
SKIP: luks1-compat-test
TEST SKIPPED: You must be root to run this test, test skipped.
SKIP: device-test
WARNING: You must be root to run this test, test skipped.
SKIP: keyring-test
WARNING: You must be root to run this test, test skipped.
SKIP: keyring-compat-test
Cannot find jq, test skipped.
SKIP: luks2-validation-test
WARNING: You must be root to run this test, test skipped.
SKIP: luks2-integrity-test
Test vectors using OpenSSL 1.1.1n  15 Mar 2022 crypto backend.
PBKDF vector 00 argon2i [OK]
PBKDF vector 01 argon2id [OK]
PBKDF vector 02 argon2i [OK]
PBKDF vector 03 argon2id [OK]
PBKDF vector 04 pbkdf2 [OK]
PBKDF vector 05 pbkdf2 [OK]
PBKDF vector 06 pbkdf2 [OK]
PBKDF vector 07 pbkdf2 [OK]
PBKDF vector 08 pbkdf2 [OK]
PBKDF vector 09 pbkdf2 [OK]
PBKDF vector 10 pbkdf2 [OK]
PBKDF vector 11 pbkdf2 [OK]
PBKDF vector 12 pbkdf2 [OK]
PBKDF vector 13 pbkdf2 [OK]
PBKDF vector 14 pbkdf2 [OK]
PBKDF vector 15 pbkdf2 [OK]
PBKDF vector 16 pbkdf2 [OK]
PBKDF vector 17 pbkdf2 [OK]
PBKDF vector 18 pbkdf2 [OK]
PBKDF vector 19 pbkdf2 [OK]
PBKDF vector 20 pbkdf2 [OK]
Hash vector 00: [crc32][sha1][sha256][sha512][ripemd160][whirlpool][blake2b-512][blake2s-256]
Hash vector 01: [crc32][sha1][sha256][sha512][ripemd160][whirlpool][blake2b-512][blake2s-256]
Hash vector 02: [crc32][sha1][sha256][sha512][ripemd160][whirlpool][blake2b-512][blake2s-256]
Hash vector 03: [crc32][sha1][sha256][sha512][ripemd160][whirlpool][blake2b-512][blake2s-256]
Hash vector 04: [crc32][sha1][sha256][sha512][ripemd160][whirlpool][blake2b-512][blake2s-256]
Hash vector 05: [crc32][sha1][sha256][sha512][ripemd160][whirlpool][blake2b-512][blake2s-256]
Hash vector 06: [crc32][sha1][sha256][sha512][ripemd160][whirlpool][blake2b-512][blake2s-256]
HMAC vector 00: [sha1][sha256][sha512]
HMAC vector 01: [sha1][sha256][sha512]
HMAC vector 02: [sha1][sha256][sha512]
HMAC vector 03: [sha1][sha256][sha512]
HMAC vector 04: [sha1][sha256][sha512]
HMAC vector 05: [sha1][sha256][sha512]
CIPHER vector 00: [aes-ecb,128bits][serpent-ecb,128bits]
CIPHER vector 01: [aes-cbc,128bits][serpent-cbc,128bits]
CIPHER vector 02: [aes-ecb,256bits][serpent-ecb,256bits]
CIPHER vector 03: [aes-cbc,256bits][serpent-cbc,256bits]
CIPHER vector 04: [aes-xts,256bits][serpent-xts,256bits]
CIPHER vector 05: [aes-xts,512bits][serpent-xts,512bits]
CIPHER vector 06: [xchacha12,aes-adiantum,256bits][xchacha20,aes-adiantum,256bits]
IV vector 00: [aes-cbc-null][512][1024][1024L][2048][2048L][4096][4096L]
IV vector 01: [aes-cbc-plain][512][1024][1024L][2048][2048L][4096][4096L]
IV vector 02: [aes-cbc-plain64][512][1024][1024L][2048][2048L][4096][4096L]
IV vector 03: [aes-cbc-plain64be][512][1024][1024L][2048][2048L][4096][4096L]
IV vector 04: [aes-cbc-essiv:sha256][512][1024][1024L][2048][2048L][4096][4096L]
IV vector 05: [aes-cbc-benbi][512][1024][1024L][2048][2048L][4096][4096L]
IV vector 06: [aes-cbc-eboiv][512][1024][1024L][2048][2048L][4096][4096L]
Defaults: [LUKS1 hash sha256] [PLAIN hash ripemd160] [VERITY hash sha256] [OK]
PASS: vectors-test
./blockwise-compat: line 318: getconf: command not found
System PAGE_SIZE=
Run tests in local filesystem
WARNING: You must be root to run remaining tests.
PASS: blockwise-compat
HEADER CHECK
 bitlk-images/bitlk-aes-cbc-128-4k.img [OK]
 bitlk-images/bitlk-aes-cbc-128.img [OK]
 bitlk-images/bitlk-aes-cbc-256.img [OK]
 bitlk-images/bitlk-aes-cbc-elephant-128.img [OK]
 bitlk-images/bitlk-aes-cbc-elephant-256.img [OK]
 bitlk-images/bitlk-aes-xts-128-4k.img [OK]
 bitlk-images/bitlk-aes-xts-128-eow.img [OK]
 bitlk-images/bitlk-aes-xts-128-new-entry.img [OK]
 bitlk-images/bitlk-aes-xts-128-smart-card.img [OK]
 bitlk-images/bitlk-aes-xts-128-startup-key-win11.img [OK]
 bitlk-images/bitlk-aes-xts-128-startup-key.img [OK]
 bitlk-images/bitlk-aes-xts-128.img [OK]
 bitlk-images/bitlk-aes-xts-256.img [OK]
 bitlk-images/bitlk-clearkey-aes-cbc-128.img [OK]
 bitlk-images/bitlk-togo-aes-cbc-128.img [OK]
 bitlk-images/bitlk-togo-aes-xts-128.img [OK]
WARNING: You must be root to run activation part of test, test skipped.
PASS: bitlk-compat-test
Checking dlopen(../.libs/libcryptsetup.so)...OK
Performed 120 symbol checks in total.
PASS: run-all-symbols
WARNING: You must be root to run this test, test skipped.
SKIP: verity-compat-test
WARNING: You must be root to run this test, test skipped.
SKIP: reencryption-compat-test
WARNING: You must be root to run this test, test skipped.
SKIP: reencryption-compat-test2
WARNING: You must be root to run this test, test skipped.
SKIP: luks2-reencryption-test
WARNING: test require jq binary, test skipped.
SKIP: luks2-reencryption-mangle-test
WARNING: You must be root to run this test, test skipped.
SKIP: integrity-compat-test
=======================
1 of 6 tests failed
(23 tests were not run)
=======================
make[3]: *** [Makefile:802: check-TESTS] Error 1
make[3]: Leaving directory '/build/cryptsetup-2.4.3/tests'
make[2]: *** [Makefile:928: check-am] Error 2
make[2]: Leaving directory '/build/cryptsetup-2.4.3/tests'
make[1]: *** [Makefile:930: check] Error 2
make[1]: Leaving directory '/build/cryptsetup-2.4.3/tests'
make: *** [Makefile:2604: check-recursive] Error 1
error: builder for '/nix/store/a7ycpsqi9c9lgflhf6rc3yib5drqa74c-cryptsetup-2.4.3.drv' failed with exit code 2;
       last 10 log lines:
       > 1 of 6 tests failed
       > (23 tests were not run)
       > =======================
       > make[3]: *** [Makefile:802: check-TESTS] Error 1
       > make[3]: Leaving directory '/build/cryptsetup-2.4.3/tests'
       > make[2]: *** [Makefile:928: check-am] Error 2
       > make[2]: Leaving directory '/build/cryptsetup-2.4.3/tests'
       > make[1]: *** [Makefile:930: check] Error 2
       > make[1]: Leaving directory '/build/cryptsetup-2.4.3/tests'
       > make: *** [Makefile:2604: check-recursive] Error 1
       For full logs, run 'nix log /nix/store/a7ycpsqi9c9lgflhf6rc3yib5drqa74c-cryptsetup-2.4.3.drv'.
error: 1 dependencies of derivation '/nix/store/n0spz83536vqb036d2x2fn7pmmkwc0qz-systemd-250.4.drv' failed to build
```
