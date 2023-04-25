From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luksroot: fix issue when yubikey is detached during boot process
Date: Tue, 25 Apr 2023 14:00:16 +0000
Message-ID: <228144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228144
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #228141, which describes an issue where detaching Yubikey during the boot process causes cryptsetup to write empty passphrase instead of the challenge-response salt stored on the boot drive.

###### Description of changes

#228141 contains detailed description of the issue. Basically when using `boot.initrd.luks.devices.<name>.yubikey.storage.path` there's a multiple second long process, between Yubikey calls. If the key is removed between these two calls, multiple variables are left empty due to failing calls, finally resulting in `luksChangeKey` writing empty passphrase to the device, which breaks expected functionality of `luksroot`. This fix simply checks for the returned variable from the second call, making sure that it has been populated before continuing. If the variable is empty, a warning message is displayed that the salt hasn't been rotated.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/228144
base-commit: 05a8a32f6093d278975e27c0075530fc377a09e8
