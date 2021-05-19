From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixosTests.vscodium: rename machines
Date: Wed, 19 May 2021 12:35:24 +0000
Message-ID: <123680.patch.2a04ae8b1252@nixpkgs.nixlore.dev>
In-Reply-To: <123680@nixpkgs.nixlore.dev>
References: <123680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123680/commits/2a04ae8b125285ed980722614e75e220ee9847c8
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/vscodium.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/vscodium.nix b/nixos/tests/vscodium.nix
index e217c1ec80f9..565296a5a738 100644
--- a/nixos/tests/vscodium.nix
+++ b/nixos/tests/vscodium.nix
@@ -1,6 +1,6 @@
 let
   tests = {
-    vscodium-wayland = { pkgs, ... }: {
+    wayland = { pkgs, ... }: {
       imports = [ ./common/wayland-cage.nix ];
 
       services.cage.program = ''
@@ -11,7 +11,7 @@ let
 
       fonts.fonts = with pkgs; [ dejavu_fonts ];
     };
-    vscodium-xorg = { pkgs, ... }: {
+    xorg = { pkgs, ... }: {
       imports = [ ./common/user-account.nix ./common/x11.nix ];
 
       virtualisation.memorySize = 2047;
@@ -25,7 +25,10 @@ let
 
   mkTest = name: machine:
     import ./make-test-python.nix ({ pkgs, ... }: {
-      inherit name machine;
+      inherit name;
+
+      nodes = { "${name}" = machine; };
+
       meta = with pkgs.lib.maintainers; {
         maintainers = [ synthetica turion ];
       };
