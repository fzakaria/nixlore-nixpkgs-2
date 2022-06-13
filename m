From: "christoph-cullmann" <christoph-cullmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt qtbase patch overrides env vars for QT_PLUGIN_PATH
Date: Mon, 13 Jun 2022 18:47:47 +0000
Message-ID: <177558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177558
X-GitHub-Login: christoph-cullmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I am a KDE developer and played a bit with Nix/NixOS.

One thing that directly cause issues for me is that the patched Qt5 ignores the QT_PLUGIN_PATH variable set in the normal KDE development environment.

I found the patch to Qt5:

https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0009-qtbase-qtpluginpath.patch

The issue is that these paths are added in front of the env var paths.

If one would move this just below the code that adds the stuff from them, it should work properly again and the user set stuff should have priority.

Would it be an issue to alter this?

@nrdxp
@ttuegel 

Perhaps I miss context why this order was chosen.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177558
