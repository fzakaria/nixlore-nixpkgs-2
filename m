From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ibus: support gtk4
Date: Fri, 11 Mar 2022 16:34:19 +0000
Message-ID: <163683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163683
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upstream ibus-1.5.24 (in nixpkgs) supports gtk4.

It will be good if we enable gtk4 support in nixpkgs.

I fail to enable it with the following patch.

```
diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
index 50b9dba51d3..d620930c7db 100644
--- a/pkgs/tools/inputmethods/ibus/default.nix
+++ b/pkgs/tools/inputmethods/ibus/default.nix
@@ -15,6 +15,7 @@
 , gobject-introspection
 , gtk2
 , gtk3
+, gtk4
 , gtk-doc
 , runCommand
 , isocodes
@@ -98,6 +99,7 @@ stdenv.mkDerivation rec {
     "--with-unicode-emoji-dir=${unicode-emoji}/share/unicode/emoji"
     "--with-emoji-annotation-dir=${cldr-emoji-annotation}/share/unicode/cldr/common/annotations"
     "--with-ucd-dir=${unicode-character-database}/share/unicode"
+    "--enable-gtk4"
   ];
 
   makeFlags = [
@@ -129,6 +131,7 @@ stdenv.mkDerivation rec {
     python3.pkgs.pygobject3 # for pygobject overrides
     gtk2
     gtk3
+    gtk4
     isocodes
     json-glib
     libnotify
-- 
2.35.1

```


### Notify maintainers
@ttuegel  @sowelisuwi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163683
