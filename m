From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS needs tests for booting from a clean root partition
Date: Sun, 02 May 2021 12:46:10 +0000
Message-ID: <121505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121505
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in https://github.com/NixOS/nixpkgs/pull/112823#issuecomment-828150507, NixOS needs tests to ensure that any directory which it stores state in between reboots are part of `pathsNeededForBoot`, to ensure they don't get mounted late (causing that state to go unused by the init scripts).

**What should not happen:**

1. Init scripts create an empty `/foo`, building initial state from that
2. `/foo` gets mounted, hiding its at-boot contents
3. The user runs `nixos-rebuild`, causing the activation script to run
4. The activation script writes state to `/foo`
5. The user reboots, causing the at-boot `/foo` to be lost if using [Impermanence](https://github.com/nix-community/impermanence), or following [Erase your darlings ](https://grahamc.com/blog/erase-your-darlings) or [tmpfs as root](https://elis.nu/blog/2020/05/nixos-tmpfs-as-root/)
6. Init scripts create an empty `/foo`, building initial state from that

**Possibly relevant people:**

@grahamc, @talyz, @etu

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121505
