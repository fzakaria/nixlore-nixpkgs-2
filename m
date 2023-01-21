From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.pantheon: ensure switchboard starts
Date: Sat, 21 Jan 2023 15:52:17 +0000
Message-ID: <211953.patch.009cdb01c71c@nixpkgs.nixlore.dev>
In-Reply-To: <211953@nixpkgs.nixlore.dev>
References: <211953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211953/commits/009cdb01c71c5ffefcf9d831f1dec7e0cb0a6627
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this is something that can be easily broken during libsoup3 migration.
---
 nixos/tests/pantheon.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/pantheon.nix b/nixos/tests/pantheon.nix
index 7594c239e9b3..d24d9a92c0a6 100644
--- a/nixos/tests/pantheon.nix
+++ b/nixos/tests/pantheon.nix
@@ -48,6 +48,12 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
         machine.wait_until_succeeds("pgrep plank")
         machine.wait_for_window("plank")
 
+    with subtest("Open system settings"):
+        machine.execute("su - ${user.name} -c 'DISPLAY=:0 io.elementary.switchboard >&2 &'")
+        # Wait for all plugins to be loaded before we check if the window is still there.
+        machine.sleep(5)
+        machine.wait_for_window("io.elementary.switchboard")
+
     with subtest("Open elementary terminal"):
         machine.execute("su - ${user.name} -c 'DISPLAY=:0 io.elementary.terminal >&2 &'")
         machine.wait_for_window("io.elementary.terminal")
