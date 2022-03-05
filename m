From: =?utf-8?q?=C3=81tila_Saraiva?= <atilasaraiva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oil-buku: improved syntax
Date: Sat, 05 Mar 2022 03:53:18 +0000
Message-ID: <162845.patch.d530f3d3d22f@nixpkgs.nixlore.dev>
In-Reply-To: <162845@nixpkgs.nixlore.dev>
References: <162845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162845/commits/d530f3d3d22f3c0b50b7515e5bf0fc28cff62408
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/oil-buku/default.nix | 44 ++++++++++++++++++++
 pkgs/applications/misc/oil/default.nix      | 45 ---------------------
 pkgs/top-level/all-packages.nix             |  2 +-
 3 files changed, 45 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/applications/misc/oil-buku/default.nix
 delete mode 100644 pkgs/applications/misc/oil/default.nix

diff --git a/pkgs/applications/misc/oil-buku/default.nix b/pkgs/applications/misc/oil-buku/default.nix
new file mode 100644
index 000000000000..e0c054882886
--- /dev/null
+++ b/pkgs/applications/misc/oil-buku/default.nix
@@ -0,0 +1,44 @@
+{ stdenvNoCC, lib, fetchFromGitHub, jq, gawk, peco, makeWrapper }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "oil-buku";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "AndreiUlmeyda";
+    repo = "oil";
+    rev = version;
+    sha256 = "12g0fd7h11hh94b2pyg3pqwbf8bc7gcnrnm1qqbf18s6z02b6ixr";
+  };
+
+  postPatch = ''
+    substituteInPlace src/oil --replace \
+      "LIBDIR=/usr/local/lib/oil" "LIBDIR=${placeholder "out"}/lib"
+
+    substituteInPlace src/json-to-line.jq --replace \
+      "/usr/bin/env -S jq" "${jq}/bin/jq"
+
+    substituteInPlace src/format-columns.awk --replace \
+      "/usr/bin/env -S awk" "${gawk}/bin/awk"
+  '';
+
+  makeFlags = [
+    "BINDIR=${placeholder "out"}/bin"
+    "LIBDIR=${placeholder "out"}/lib"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup = ''
+    wrapProgram $out/bin/oil \
+        --prefix PATH : ${lib.makeBinPath [ peco ]}
+  '';
+
+  meta = with lib; {
+    description = "Search-as-you-type cli frontend for the buku bookmarks manager using peco";
+    homepage = "https://github.com/AndreiUlmeyda/oil";
+    license = licenses.gpl3Only;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ atila ];
+  };
+}
diff --git a/pkgs/applications/misc/oil/default.nix b/pkgs/applications/misc/oil/default.nix
deleted file mode 100644
index 173cea2ee1cb..000000000000
--- a/pkgs/applications/misc/oil/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ stdenvNoCC, lib, fetchFromGitHub, jq, gawk, peco, makeWrapper }:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "oil-buku";
-  version = "0.3.2";
-
-  src = fetchFromGitHub {
-    owner = "AndreiUlmeyda";
-    repo = "oil";
-    rev = version;
-    sha256 = "12g0fd7h11hh94b2pyg3pqwbf8bc7gcnrnm1qqbf18s6z02b6ixr";
-  };
-
-  postPatch = ''
-    substituteInPlace src/oil --replace \
-      "LIBDIR=/usr/local/lib/oil" "LIBDIR=${placeholder "out"}/lib"
-
-    substituteInPlace Makefile --replace \
-      "LIBDIR ?= /usr/local/lib/oil" "LIBDIR ?= ${placeholder "out"}/lib" \
-
-    substituteInPlace Makefile --replace \
-      "BINDIR ?= /usr/local/bin" "BINDIR ?= ${placeholder "out"}/bin"
-
-    substituteInPlace src/json-to-line.jq --replace \
-      "/usr/bin/env -S jq" "${jq}/bin/jq"
-
-    substituteInPlace src/format-columns.awk --replace \
-      "/usr/bin/env -S awk" "${gawk}/bin/awk"
-  '';
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postFixup = ''
-    wrapProgram $out/bin/oil \
-        --prefix PATH : ${lib.makeBinPath [ peco ]}
-  '';
-
-  meta = with lib; {
-    description = "Search-as-you-type cli frontend for the buku bookmarks manager using peco";
-    homepage = "https://github.com/AndreiUlmeyda/oil";
-    license = licenses.gpl3Only;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ atila ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f70eec52d1b..9ea8956c7a48 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3630,7 +3630,7 @@ with pkgs;
 
   odafileconverter = libsForQt5.callPackage ../applications/graphics/odafileconverter {};
 
-  oil-buku = callPackage ../applications/misc/oil { };
+  oil-buku = callPackage ../applications/misc/oil-buku { };
 
   ossutil = callPackage ../tools/admin/ossutil {};
 
