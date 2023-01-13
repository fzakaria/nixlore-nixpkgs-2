From: "michaelBelsanti" <quasigod-io@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-kde: init at unstable-2022-11-26
Date: Fri, 13 Jan 2023 15:11:52 +0000
Message-ID: <210542.patch.18e1e760b6c1@nixpkgs.nixlore.dev>
In-Reply-To: <210542@nixpkgs.nixlore.dev>
References: <210542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210542/commits/18e1e760b6c168f675e6b91d77ea88d4a191c4c8
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/catppuccin-kde/default.nix | 30 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/data/themes/catppuccin-kde/default.nix

diff --git a/pkgs/data/themes/catppuccin-kde/default.nix b/pkgs/data/themes/catppuccin-kde/default.nix
new file mode 100644
index 000000000000..b31b075a8fca
--- /dev/null
+++ b/pkgs/data/themes/catppuccin-kde/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "kde";
+  version = "unstable-2022-11-26";
+
+  src = fetchFromGitHub {
+    owner = "catppuccin";
+    repo = pname;
+    rev = "249df3ec0cdae79af379f4a10b802c50feac89ba";
+    hash = "sha256-CH9GJnFqqdyIzW7VfGb3oB1YPULEZsfK3d1eyFALwKc=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/{plasma/look-and-feel,color-schemes}
+    find . -type f -name "Catppuccin*.colors" -exec cp "{}" $out/share/color-schemes \;
+    find . -type f -name "*.tar.gz" -exec tar -xzf "{}" \;
+    cp -R Catppuccin-* $out/share/plasma/look-and-feel
+  '';
+
+  meta = with lib; {
+    description = "Soothing pastel theme for KDE";
+    homepage = "https://github.com/catppuccin/kde";
+    license = licenses.mit;
+    maintainers = with maintainers; [ michaelBelsanti ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fc02f304cf6..6741423d2776 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -365,6 +365,8 @@ with pkgs;
 
   catppuccin-gtk = callPackage ../data/themes/catppuccin-gtk { };
 
+  catppuccin-kde = callPackage ../data/themes/catppuccin-kde { };
+
   btdu = callPackage ../tools/misc/btdu { };
 
   cereal = callPackage ../development/libraries/cereal { };
