From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] POC: vulkan-gaming with HDR using latest gamescope and linux-hdr
Date: Wed, 08 Feb 2023 17:42:18 +0000
Message-ID: <215343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215343
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I won't merge this PR while all the packages here modified haven't released a new stable version.

But, we can use it as a milestone, or an always up-to-date guide for HDR.

I'm aware ofborg will tag some maintainers, sorry. Please don't hesitate to remove yourself from review and unsubscribe.

This depends on https://github.com/NixOS/nixpkgs/pull/187507 (included here)

### How to use it?

1. Merge this to your nixpkgs or use my branch as nixpkgs source.
2. Add this to your setup:
```nix
{ lib, ... }:
{
  # GameScope session
  programs.gamescope.enable = true;
  programs.steam.gamescopeSession.enable = true;

  specialisation.hdr.configuration = {
    system.nixos.tags = [ "hdr" ];
    boot.kernelPackages = lib.mkForce pkgs.linuxPackages_testing_hdr;
    environment.variables =
      {
        DXVK_HDR = "1";
        ENABLE_GAMESCOPE_WSI = "1";
      };
    programs.gamescope.args = lib.mkForce [ "--rt" "--hdr-enabled" ];
  };
}
```
3. Reboot, picking the new HDR entry in your bootloader.
4. Select the new “Steam Gamescope” session, or, login in tty3 and launch `steam-gamescope`.
5. Your display should change to HDR mode automatically, Steam colors should be fine.
6. Search in your steam library for the "Steam Linux Runtime - Soldier" (should be under "Tools") and change in "Properties" > "Beta" for opt into "client_beta".
7. Go game something, use recent Proton versions (experimental or GE)!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215343
base-commit: 88b86dc02bb3545ef43181c5b407a9e4134d058e
