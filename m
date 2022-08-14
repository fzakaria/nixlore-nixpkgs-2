From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt6.qtbase: Could not find qmake spec 'linux-g++'
Date: Sun, 14 Aug 2022 09:08:48 +0000
Message-ID: <186599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186599
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running `qmake` throws `Could not find qmake spec 'linux-g++'`

not a fix
fix: install mkspecs files from qtbase source tree
```diff
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -206,6 +206,7 @@ stdenv.mkDerivation rec {
   postInstall = ''
     mkdir -p $dev
     mv $out/mkspecs $out/bin $out/libexec $dev/
+    cp -r ../mkspecs/* $dev/mkspecs/
   '';
 
   dontStrip = debugSymbols;
```
### Notify maintainers
@NickCao

### Related
#186570

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186599
