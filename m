From: "qbg" <qbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mathematica: prefer substituteInPlace over sed
Date: Sun, 28 Nov 2021 01:12:57 +0000
Message-ID: <147641.patch.2bdaa8d08300@nixpkgs.nixlore.dev>
In-Reply-To: <147641@nixpkgs.nixlore.dev>
References: <147641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147641/commits/2bdaa8d08300460f24bb3be13e99a6a658ae4207
X-GitHub-Login: qbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduces the amount of escaping needed for these literal string replacements.
---
 pkgs/applications/science/math/mathematica/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index 34e3aaa14382..af8826388977 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -90,10 +90,15 @@ stdenv.mkDerivation rec {
     cd Installer
     # don't restrict PATH, that has already been done
     sed -i -e 's/^PATH=/# PATH=/' MathInstaller
-    sed -i -e 's/\/bin\/bash/\/bin\/sh/' MathInstaller
+
+    # Fix the installation script as follows:
+    # 1. Adjust the shebang
+    # 2. Use the wrapper in the desktop items
+    substituteInPlace MathInstaller \
+      --replace "/bin/bash" "/bin/sh" \
+      --replace "Executables/Mathematica" "../../bin/mathematica"
 
     # Install the desktop items
-    sed -i -e 's/Executables\/Mathematica/..\/..\/bin\/mathematica/' MathInstaller
     export XDG_DATA_HOME="$out/share"
 
     echo "=== Running MathInstaller ==="
