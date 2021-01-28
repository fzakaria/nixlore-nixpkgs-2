From: "tmountain" <tmountain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] uboot: add ubootNanoPCT4 for NanoPC-T4
Date: Thu, 28 Jan 2021 19:00:57 +0000
Message-ID: <111034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111034
X-GitHub-Login: tmountain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds support for the NanoPC-T4 to u-boot. The NanoPC-T4 does [not work with upstream u-boot out of the box](https://lists.denx.de/pipermail/u-boot/2021-January/437950.html) , so I created a custom repo and applied the necessary changes, which I [extracted from the Armbian builder project](https://github.com/tmountain/u-boot-nanopct4/blob/main/README.md).

The repo referenced in my PR is the result of applying [this patch](https://github.com/tmountain/u-boot-nanopct4/blob/main/vendor/patches/v2020.10.patch) to the v2020.10 u-boot release.

The NanoPC-T4 will not boot if you build u-boot against a bl31.elf file. It only works if you produce a standalone trust.bin via the rkbin trust_merger utility. I have not been able to determine why this is, but Armbian ships with a custom trust.ini file with the following section which may play a role:

```
[BL31_OPTION]
SEC=1
PATH=bl31.elf
ADDR=0x10000
```

The trust_merger utility does not work with Nix out of the box, so I created a [separate derivation](https://github.com/tmountain/u-boot-nanopct4/blob/main/rkbin/default.nix) to wrap it and make it run successfully. This resulted in the need to add a reference to callPackage to the uboot derivation.

If you'd prefer that I reformulate the PR to do the actual patching during the build, I can try to accommodate that request with some basic guidance.

###### Things done

* Created a ubootNanoPCT4 attribute which builds working images for the NanoPC-T4.

- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested execution of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111034
base-commit: 6964689aff0e97424e594a52bf90673576ee8878
