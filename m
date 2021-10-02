From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/modules/.../systemd-boot: allow systemd with point releases
Date: Sat, 02 Oct 2021 06:59:28 +0000
Message-ID: <140242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140242
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the change nixos-rebuild was failing as:

    # nixos-rebuild switch
    building Nix...
    building the system configuration...
    could not find any previously installed systemd-boot

It happens because systemt version does not match regex:

    $ bootctl | fgrep systemd-boot
    File: └─/EFI/systemd/systemd-bootx64.efi (systemd-boot 249.4)

While regex assumes:

    m = re.search("^\W+File:.*/EFI/(BOOT|systemd)/.*\.efi \(systemd-boot (\d+)\)$",

The change allows more point digits for systemd.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140242
base-commit: 0f3893d55a06f4a509642b1deb1465560930237f
