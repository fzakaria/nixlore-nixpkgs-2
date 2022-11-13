From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter: Expose flutterDrv, patch directories for external use
Date: Sun, 13 Nov 2022 04:21:28 +0000
Message-ID: <200986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200986
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [Flutter package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/flutter/default.nix) provides a `mkFlutter` function to allow customized Flutter derivations to be made.

Internally, however, it uses a `flutterDrv` function that calls `mkFlutter` with URLs generated from the given version number. Patches are also used internally, but there is no way (that I know of) to access these externally.

I propose that `flutterDrv` and `flutter2Patches`/`flutter3Patches` attributes get added to the attribute set along with `mkFlutter`, to make it easier to create custom Flutter derivations.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200986
