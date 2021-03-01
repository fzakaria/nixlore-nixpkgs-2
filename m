From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/anbox: remove systemd-udev-settle
Date: Mon, 01 Mar 2021 18:31:59 +0000
Message-ID: <114772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114772
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Remove systemd-udev-settle as part of #73095.

The anbox session manager seems to start without issues when
systemd-udev-settle is masked or the dependency removed.

Tested with:

    $ nix-build nixos/ -A vm --arg configuration '
      {
        virtualisation.anbox.enable = true;
        users.users.root.hashedPassword = "";
      }'

###### Things done

- [x] Tested anbox-container-manager.service starts at boot
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114772
base-commit: 82f8784f6a0b6c7fc6c57a734d9a49baff70e33e
