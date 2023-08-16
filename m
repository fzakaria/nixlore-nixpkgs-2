From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.budgie: Re-add checks for budgie-wm
Date: Wed, 16 Aug 2023 15:42:35 +0000
Message-ID: <249561.patch.ba96b6bdaaa2@nixpkgs.nixlore.dev>
In-Reply-To: <249561@nixpkgs.nixlore.dev>
References: <249561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249561/commits/ba96b6bdaaa276fbb6d0007a7b196017ac169077
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the shell of the desktop, it is still a good idea to do something with it.
---
 nixos/tests/budgie.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/budgie.nix b/nixos/tests/budgie.nix
index 34ee1e303de9..19d9b2bd0bed 100644
--- a/nixos/tests/budgie.nix
+++ b/nixos/tests/budgie.nix
@@ -52,10 +52,16 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
           machine.wait_for_window("budgie-daemon")
           machine.wait_until_succeeds("pgrep budgie-panel")
           machine.wait_for_window("budgie-panel")
+          # We don't check xwininfo for this one.
+          # See https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1155312754
+          machine.wait_until_succeeds("pgrep budgie-wm")
 
       with subtest("Open MATE terminal"):
           machine.succeed("su - ${user.name} -c 'DISPLAY=:0 mate-terminal >&2 &'")
           machine.wait_for_window("Terminal")
+
+      with subtest("Check if budgie-wm has ever coredumped"):
+          machine.fail("coredumpctl --json=short | grep budgie-wm")
           machine.sleep(20)
           machine.screenshot("screen")
     '';
