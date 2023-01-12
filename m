From: "Matheus Vieira" <matheus.v4200@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] capitaine-cursors-themed: init at r5
Date: Thu, 12 Jan 2023 20:00:24 +0000
Message-ID: <210419.patch.1d852d7bcd6c@nixpkgs.nixlore.dev>
In-Reply-To: <210419@nixpkgs.nixlore.dev>
References: <210419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210419/commits/1d852d7bcd6ca7c5c45b02e15382e01f9f345344
X-GitHub-Login: Math-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../capitaine-cursors-themed/default.nix      | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/data/icons/capitaine-cursors-themed/default.nix

diff --git a/pkgs/data/icons/capitaine-cursors-themed/default.nix b/pkgs/data/icons/capitaine-cursors-themed/default.nix
new file mode 100644
index 000000000000..d86ce3f8161a
--- /dev/null
+++ b/pkgs/data/icons/capitaine-cursors-themed/default.nix
@@ -0,0 +1,21 @@
+{ lib, fetchzip }:
+fetchzip rec {
+  pname = "capitaine-cursors-themed";
+  version = "5";
+  stripRoot = false;
+  url = "https://github.com/sainnhe/capitaine-cursors/releases/download/r${version}/Linux.zip";
+  sha256 = "jQNAXuR/OtvohWziGYgb5Ni2/tEIGaY9HIyUUW793EY=";
+
+  postFetch = ''
+    mkdir -p $out/share/icons
+    cp -r ./ $out/share/icons
+  '';
+
+  meta = with lib; {
+    description = "A fork of the capitaine cursor theme, with some additional variants (Gruvbox, Nord, Palenight) and support for HiDPI";
+    homepage = "https://github.com/sainnhe/capitaine-cursors";
+    license = licenses.lgpl3Only;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.math-42 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e15d2571837..682570a002e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26505,6 +26505,8 @@ with pkgs;
 
   capitaine-cursors = callPackage ../data/icons/capitaine-cursors { };
 
+  capitaine-cursors-themed = callPackage ../data/icons/capitaine-cursors-themed { };
+
   carlito = callPackage ../data/fonts/carlito {};
 
   cascadia-code = callPackage ../data/fonts/cascadia-code { };
