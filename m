From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/phosh: remove flakey subtests
Date: Sun, 06 Nov 2022 09:14:55 +0000
Message-ID: <199819.patch.95707d73ff52@nixpkgs.nixlore.dev>
In-Reply-To: <199819@nixpkgs.nixlore.dev>
References: <199819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199819/commits/95707d73ff52a55e7fb5cdf0dd88158b1570b396
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/phosh.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/nixos/tests/phosh.nix b/nixos/tests/phosh.nix
index b01469062c11..6c6357f58096 100644
--- a/nixos/tests/phosh.nix
+++ b/nixos/tests/phosh.nix
@@ -61,16 +61,5 @@ in {
 
         phone.wait_for_text("All Apps")
         phone.screenshot("03launcher")
-
-    with subtest("Check that we can launch an app"):
-        phone.send_chars("settings\n\n", delay=0.2)
-
-        phone.wait_for_text("Network")
-        phone.screenshot("04settings")
-
-    with subtest("Check that we can summon the on-screen keyboard"):
-        phone.succeed("busctl call --machine=nixos@.host --user sm.puri.OSK0 /sm/puri/OSK0 sm.puri.OSK0 SetVisible b true")
-        phone.wait_for_text("123") # Button label for the number layer
-        phone.screenshot("05keyboard")
   '';
 })
