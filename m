From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: issue collection/overview of wxWidgets, wxGTK, wxPython (Phoenix), wxmac
Date: Wed, 17 Jun 2020 03:06:12 +0000
Message-ID: <90654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90654
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### FUD surrounding these packages mostly around resolving [a kicad issue suspected to be caused by an incompatibility between wxWidgets 3.1.2 and wxPython 4.0.7](https://gitlab.com/kicad/code/kicad/-/issues/4431)

0. except for `wxmac`, none of these have a listed maintainer
1. [wxPython releases depend on non-release wxWidgets revision](https://github.com/wxWidgets/Phoenix/tree/35e0b9cea8d9e3c3afad9fe4e401ebfbb4f33555/ext)
  With [help from their forum](https://discuss.wxpython.org/t/34706), [i got `wxPython 4.1.0` building](https://github.com/evils/nixpkgs/commit/101d1e9b36102e4e80496106f7bb25b6f6d06c8b)
  The result however is not usable probably due to it being in a `buildPythonPackage`
  1.1 issues due to the mismatch between wxPython's bundled wxWidgets and nixpkgs' wxGTK persist (#135607)
  1.2 upstream issue about this: https://github.com/wxWidgets/Phoenix/issues/1961
2. we now have wxGTK3*-gtk[2|3] (#90428)
  While a practical and well meant approach by @peterhoeg to transitioning to gtk3 (#73145)
  This means we have 4 packages providing `wxWidgets`,
  plus `wxmac` and possibly the need for a `wxPython.wxWidgets`
3. `wxPython`, `wxPython30`, `wxPython_4_0`
  What attribute should `wxPython-4.1.0` be?
  @veprbl seemingly suggested the `_4_0` [here](https://github.com/NixOS/nixpkgs/pull/64047#discussion_r299567157)
4. `pkgs.wxGTK` provides `wxGTK` but the pname is `wxwidgets`, [their docs](https://docs.wxwidgets.org/3.0/page_port.html#page_port_wxgtk) suggest it should be `wxGTK`?
  4.1. `wxmac` should be `wxOSX`?

### possibly interested parties
@deliciouslytyped @tbenst @lopsided98 @worldofpeace @matthewbauer @vcunat @FRidh @LnL7 @matthuszagh @tokudan

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90654
