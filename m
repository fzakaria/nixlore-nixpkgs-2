From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poke: init at 1.0
Date: Sat, 27 Feb 2021 15:03:40 +0000
Message-ID: <114565.patch.215764bd8a7c@nixpkgs.nixlore.dev>
In-Reply-To: <114565@nixpkgs.nixlore.dev>
References: <114565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114565/commits/215764bd8a7c790c588394df027331f8092c1a79
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/poke/default.nix | 61 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/applications/editors/poke/default.nix

diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
new file mode 100644
index 000000000000..739d8f3d24b7
--- /dev/null
+++ b/pkgs/applications/editors/poke/default.nix
@@ -0,0 +1,61 @@
+{ lib
+, stdenv
+, fetchurl
+, pkg-config
+, boehmgc
+, indent
+, json_c
+, libiconv
+, libintl
+, readline
+, enable-gui ? true
+, tcl
+, tk
+}:
+
+stdenv.mkDerivation rec {
+  pname = "poke";
+  version = "1.0";
+
+  src = fetchurl {
+    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
+    sha256 = "3pMLhwDAdys8LNDQyjX1D9PXe9+CxiUetRa0noyiWwo=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    boehmgc
+    indent
+    json_c
+    libiconv
+    libintl
+    readline
+  ];
+
+  configureFlags = [
+    "--enable-mi"
+  ];
+
+  meta = with lib; {
+    homepage = "http://www.jemarch.net/poke";
+    description = "Extensible editor for structured binary data";
+    longDescription = ''
+      GNU poke is a new interactive editor for binary data. Not limited to
+      editing basic entities such as bits and bytes, it provides a full-fledged
+      procedural, interactive programming language designed to describe data
+      structures and to operate on them. Once a user has defined a structure for
+      binary data (usually matching some file format) she can search, inspect,
+      create, shuffle and modify abstract entities such as ELF relocations, MP3
+      tags, DWARF expressions, partition table entries, and so on, with
+      primitives resembling simple editing of bits and bytes. The program comes
+      with a library of already written descriptions (or "pickles" in poke
+      parlance) for many binary formats.
+    '';
+    license = with licenses; gpl3Plus;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = with platforms; unix;
+  };
+}
+# TODO [ AndersonTorres ]: libnbd support (the lib is not in Nixpkgs yet)
+# TODO [ AndersonTorres ]: libtextstyle support (the lib is not in Nixpkgs yet)
+# TODO [ AndersonTorres ]: GUI support (tcl and tk were not found)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 88edafd49fa9..38ed739209d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5897,6 +5897,8 @@ in
 
   ox = callPackage ../applications/editors/ox { };
 
+  poke = callPackage ../applications/editors/poke { };
+
   file-rename = callPackage ../tools/filesystems/file-rename { };
 
   kcollectd = libsForQt5.callPackage ../tools/misc/kcollectd {};
