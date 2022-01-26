From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/breitbandmessung: use virtualisation.resolution option
Date: Wed, 26 Jan 2022 13:08:38 +0000
Message-ID: <156855.patch.9ec1d80c5580@nixpkgs.nixlore.dev>
In-Reply-To: <156855@nixpkgs.nixlore.dev>
References: <156855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156855/commits/9ec1d80c55807213d54548708c52a8c1c9a7df4a
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/breitbandmessung.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/breitbandmessung.nix b/nixos/tests/breitbandmessung.nix
index 0ad82d45331d..12b1a094839b 100644
--- a/nixos/tests/breitbandmessung.nix
+++ b/nixos/tests/breitbandmessung.nix
@@ -8,6 +8,9 @@ import ./make-test-python.nix ({ lib, ... }: {
       ./common/x11.nix
     ];
 
+    # increase screen size to make the whole program visible
+    virtualisation.resolution = { x = 1280; y = 1024; };
+
     test-support.displayManager.auto.user = "alice";
 
     environment.systemPackages = with pkgs; [ breitbandmessung ];
@@ -21,8 +24,6 @@ import ./make-test-python.nix ({ lib, ... }: {
 
   testScript = ''
     machine.wait_for_x()
-    # increase screen size to make the whole program visible
-    machine.succeed("xrandr --output Virtual-1 --mode 1280x1024")
     machine.execute("su - alice -c breitbandmessung >&2  &")
     machine.wait_for_window("Breitbandmessung")
     machine.wait_for_text("Breitbandmessung")
