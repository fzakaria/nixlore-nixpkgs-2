From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config: generate DHCP config in hardware-configuration.nix instead
Date: Tue, 16 Nov 2021 10:57:03 +0000
Message-ID: <146226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146226
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The [function that generates the DHCP configuration](https://github.com/NixOS/nixpkgs/blob/6abc7cd907ea06424e7963e949cf554a6b3914c2/nixos/modules/installer/tools/nixos-generate-config.pl#L570-L586), which is hardware specific since the network interfaces are not the same on every computer, [is called](https://github.com/NixOS/nixpkgs/blob/6abc7cd907ea06424e7963e949cf554a6b3914c2/nixos/modules/installer/tools/nixos-generate-config.pl#L647) during the generation of `configuration.nix`.
If one leaves it there and later transfers `configuration.nix` to another computer, the person will be in for a nasty surprise.
I thus suggest that the generation of the DHCP configuration is moved to `hardware-configuration.nix`, where I think it should belong.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146226
