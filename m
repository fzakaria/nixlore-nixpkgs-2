From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.sway: add swaylock test
Date: Thu, 03 Feb 2022 19:40:22 +0000
Message-ID: <158027.patch.abcf236f3644@nixpkgs.nixlore.dev>
In-Reply-To: <158027@nixpkgs.nixlore.dev>
References: <158027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158027/commits/abcf236f3644451be466dfea7c4605f27af15d1d
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sway.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
index d700c63eae52..1e9e146c4b6c 100644
--- a/nixos/tests/sway.nix
+++ b/nixos/tests/sway.nix
@@ -123,6 +123,13 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     machine.wait_for_text("You pressed the exit shortcut.")
     machine.screenshot("sway_exit")
 
+    swaymsg("exec swaylock")
+    machine.wait_until_succeeds("pgrep -x swaylock")
+    machine.sleep(3)
+    machine.send_chars("${nodes.machine.config.users.users.alice.password}")
+    machine.send_key("ret")
+    machine.wait_until_fails("pgrep -x swaylock")
+
     # Exit Sway and verify process exit status 0:
     swaymsg("exit", succeed=False)
     machine.wait_until_fails("pgrep -x sway")
