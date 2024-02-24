From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: 2020-03-09 -> 2024-05-13
Date: Sat, 24 Feb 2024 14:14:27 +0000
Message-ID: <221306.c1962385264@nixpkgs.nixlore.dev>
In-Reply-To: <221306@nixpkgs.nixlore.dev>
References: <221306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221306#issuecomment-1962385264
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have rebased this PR and changed it to bump to the gn version (2024-01-22) used in the current chromium stable version. Only a handful of packages use gn, and some always override it. The **exhaustive list** is

#### non-override uses
- [aseprite](https://github.com/NixOS/nixpkgs/blob/a3e2b0de906a8fe0143c2783199abdc132dee56a/pkgs/applications/editors/aseprite/skia.nix#L22)
- [neovide](https://github.com/NixOS/nixpkgs/blob/a3e2b0de906a8fe0143c2783199abdc132dee56a/pkgs/applications/editors/neovim/neovide/default.nix#L61)
- [libsForQt5.qt5.qtwebengine](https://github.com/NixOS/nixpkgs/blob/a3e2b0de906a8fe0143c2783199abdc132dee56a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix#L65)
- [qt6.qtwebengine](https://github.com/NixOS/nixpkgs/blob/a3e2b0de906a8fe0143c2783199abdc132dee56a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix#L106)
- [python31XPackages.skia-pathops](https://github.com/NixOS/nixpkgs/blob/c5101e457206dd437330d283d6626944e28794b3/pkgs/development/python-modules/skia-pathops/default.nix#L31)

#### override uses
- [chromium](https://github.com/NixOS/nixpkgs/blob/a3e2b0de906a8fe0143c2783199abdc132dee56a/pkgs/applications/networking/browsers/chromium/default.nix#L56)
- [v8](https://github.com/NixOS/nixpkgs/blob/a3e2b0de906a8fe0143c2783199abdc132dee56a/pkgs/development/libraries/v8/default.nix#L67)

I have successfully built all of them on `x86_64-linux`. The package `oni2` was removed from nixpkgs since opening this PR.
