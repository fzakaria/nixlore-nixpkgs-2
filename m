From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Initrd improvements
Date: Fri, 04 Sep 2020 17:44:24 +0000
Message-ID: <97145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97145
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Fixing some false assumptions, such as that all u-boot images should be for ARM and compressed with gzip;
- Providing a path with a filename extension corresponding to the compression, for more clarity on what the files are (just `initrd` is still provided for compatibility);
- A number of the features which are useful for modifying from outside (especially for embedded systems) were fixed based on the platform; but using `makeInitrd` from one of the predefined platforms (like `aarch64-multiplatform`) can be significantly more convenient than defining a whole new platform — so this makes u-boot options available via the function call but optional, defaulting to the platform values;
- Fixing terminology (partly) — we're generating an initramfs, not an initrd. This needs some more work, but we refer to it as initrd all over the place and this is not a battle I want to fight all the way in this context :)
- Fixing use of initramfs secrets when cross-compiling
- Adds tests for the initramfs secret functionality, testing all compressions

Closes #96005.

###### Things done

- [x] Built a number of initramfses for embedded systems
- [x] Built my NixOS system with the initramfs
- [x] Ran uefiUsb boot test
- [?] Ensured that relevant documentation is up to date — I've updated (and added) documentation in `make-initrd.nix` itself, but not touched the relevant NixOS bits yet.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97145
base-commit: 0761aabdae4e15f65561ee37248f6c37187a4605
