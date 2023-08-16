From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.pantheon: Ensure the test fails when gala coredumps
Date: Wed, 16 Aug 2023 15:42:34 +0000
Message-ID: <249561.patch.d86dc7c016a9@nixpkgs.nixlore.dev>
In-Reply-To: <249561@nixpkgs.nixlore.dev>
References: <249561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249561/commits/d86dc7c016a95e9d6f2133db317ba505371b0a88
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be possible that pgrep failed to catch this. See the GNOME 45 PR.
---
 nixos/tests/pantheon.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/pantheon.nix b/nixos/tests/pantheon.nix
index 653fcc6edad1..dee6964644c5 100644
--- a/nixos/tests/pantheon.nix
+++ b/nixos/tests/pantheon.nix
@@ -60,6 +60,9 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
     with subtest("Open elementary terminal"):
         machine.execute("su - ${user.name} -c 'DISPLAY=:0 io.elementary.terminal >&2 &'")
         machine.wait_for_window("io.elementary.terminal")
+
+    with subtest("Check if gala has ever coredumped"):
+        machine.fail("coredumpctl --json=short | grep gala")
         machine.sleep(20)
         machine.screenshot("screen")
   '';
