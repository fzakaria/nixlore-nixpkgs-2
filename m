From: "otopetrik" <otopetrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Misleading systemd.network.netdevs..vlanConfig.Id documentation
Date: Sat, 20 Jun 2020 14:55:25 +0000
Message-ID: <91172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91172
X-GitHub-Login: otopetrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd.network.netdevs.<name>.vlanConfig.Id` as shown in the documentation is wrong:
https://github.com/NixOS/nixpkgs/blob/fea8c13075b10093db6716378fbba6636bfa7fa6/nixos/modules/system/boot/networkd.nix#L422

using string `"4"` fails with
```
building Nix...
building the system configuration...
error: cannot compare a string with an integer
(use '--show-trace' to show detailed location information)
```
using number `4` (without quotes) succeeds.

looks like it is not processed as a string, it is checked as an integer:
https://github.com/NixOS/nixpkgs/blob/fea8c13075b10093db6716378fbba6636bfa7fa6/nixos/modules/system/boot/networkd.nix#L86

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91172
