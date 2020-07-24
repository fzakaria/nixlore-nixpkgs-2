From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixosTests.installed-tests.flatpak: Fix
Date: Fri, 24 Jul 2020 14:45:09 +0000
Message-ID: <93771.patch.8d53e88346d9@nixpkgs.nixlore.dev>
In-Reply-To: <93771@nixpkgs.nixlore.dev>
References: <93771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93771/commits/8d53e88346d923e7d3114a8cfc09d45accbe5bc8
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Along with the `socat` fix in the parent commit, this makes
the Flatpak’s installed tests finally pass again.

The tests seem to need slightly over 2G of disk space,
and it appears that the test suite was ported to Python 3 in 1.5.1:
https://github.com/flatpak/flatpak/commit/2b6641575db75d8af8228749798f4ea635797577
---
 nixos/tests/installed-tests/flatpak.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/installed-tests/flatpak.nix b/nixos/tests/installed-tests/flatpak.nix
index 091c99326629..6b83d006f162 100644
--- a/nixos/tests/installed-tests/flatpak.nix
+++ b/nixos/tests/installed-tests/flatpak.nix
@@ -10,9 +10,9 @@ makeInstalledTest {
     services.xserver.displayManager.gdm.enable = false;
     services.gnome3.core-utilities.enable = false;
     services.flatpak.enable = true;
-    environment.systemPackages = with pkgs; [ gnupg ostree python2 ];
+    environment.systemPackages = with pkgs; [ gnupg ostree python3 ];
     virtualisation.memorySize = 2047;
-    virtualisation.diskSize = 1024;
+    virtualisation.diskSize = 3072;
   };
 
   testRunnerFlags = "--timeout 3600";
