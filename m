From: "AlyamanMas" <AlyamanMas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing KDE Plasma overrides user defined defaultFonts
Date: Thu, 27 Jan 2022 15:35:21 +0000
Message-ID: <157018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157018
X-GitHub-Login: AlyamanMas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Issue
So, I have my own custom set default fonts with `fonts.fontconfig.defaultFonts`, but since I installed plasma with `services.xserver.desktopManager.plasma5.enable = true` it has very annoyingly overridden them.
I believe this should be changed as the whole point of setting `fonts.fontconfig.defaultFonts` in your configuration is to change default fonts, without anything overriding them.

I have determined that the issue lies here
https://github.com/NixOS/nixpkgs/blob/d0947df00682c44dfa65c53299b63cb52757378b/nixos/modules/services/x11/desktop-managers/plasma5.nix#L377-L382

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157018
