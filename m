From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/40] kinfocenter: trying to fix symlinking to systemsettings
Date: Sat, 26 Dec 2020 21:04:52 +0000
Message-ID: <107666.patch.1c8d8735e0d3@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666/commits/1c8d8735e0d368926c7b0f7cdde21aa6ce2b3e89
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/kinfocenter.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/plasma-5/kinfocenter.nix b/pkgs/desktops/plasma-5/kinfocenter.nix
index 94b1ba8ba746..74f9d2415ede 100644
--- a/pkgs/desktops/plasma-5/kinfocenter.nix
+++ b/pkgs/desktops/plasma-5/kinfocenter.nix
@@ -20,6 +20,6 @@ mkDerivation {
   ];
 
   postPatch = ''
-    sed -i "s|\''${KDE_INSTALL_FULL_BINDIR}/systemsettings5|''${systemsettings.out}/bin/systemsettings5|" CMakeLists.txt
+    sed -i "s|create_symlink.*systemsettings5|create_symlink ${systemsettings.out}/bin/systemsettings5|" CMakeLists.txt
   '';
 }
