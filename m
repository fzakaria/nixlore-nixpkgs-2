From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux: 6.4.10 -> 6.4.11 (and higher versions) breaks TPMs on some machines
Date: Mon, 28 Aug 2023 13:01:22 +0000
Message-ID: <251967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251967
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When booted with 6.4.11 or higher, `/dev/tpm0` and `/dev/tpmrm0` disappeared from my machine (Huawei Matebook 16s). Notably, this resulted in `systemd-cryptsetup` not being able to unlock a LUKS volume provisioned using `systemd-cryptenroll` and its TPM support.

I am relying on this to allow my laptop to boot into a trusted system unattended (Secure Boot is enabled and I am using my own keys to sign UKIs).

(to be honest, I was spooked when my laptop suddenly requested a passphrase after an update, only to discover that booting into a previous configuration unlocked my LUKS volume as usual)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Verify that `/dev/tpmrm0` exists on your machine when booted with 6.4.10 or lower. (You need a TPM on your machine)
2. Boot with 6.4.11 or higher.
3. Observe `/dev/tpm0` and `/dev/tpmrm0` not existing.

### Expected behavior
`/dev/tpm0` and `/dev/tpmrm0` exist, providing access to the TPM.

### Screenshots
n/a

### Additional context
Culprit (1541cb8cdd91fe141ea7c325120f0b5287719788) was revealed via bisection and a subsequent reboot to check whether a volume provisioned with `systemd-cryptenroll --tpm2-device=auto` unlocks without a passphrase.

6.4 currently corresponds to `linuxPackages_latest`. However, `linuxPackages` (at least 6.1.47) is also seemingly affected. I have not performed a bisection to see which update introduced this behavior on `linuxPackages`, but I suspect it might've been introduced in a neighboring update commit batch.

### Notify maintainers

Kernel maintainers: @TredwellGit @Ma27 @NeQuissimus @alyssais @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251967
