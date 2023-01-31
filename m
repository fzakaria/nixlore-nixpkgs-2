From: "Karmanyaah Malhotra" <karmanyaah.git@malhotra.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/kubo: Test Kubo restart after a crash
Date: Tue, 31 Jan 2023 17:39:01 +0000
Message-ID: <213816.patch.5fb09c9e3a88@nixpkgs.nixlore.dev>
In-Reply-To: <213816@nixpkgs.nixlore.dev>
References: <213816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213816/commits/5fb09c9e3a88dd9c291ea6aeab3b63923d325d6a
X-GitHub-Login: karmanyaahm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move strip() to definition

Co-authored-by: Luflosi <Luflosi@users.noreply.github.com>
---
 nixos/tests/kubo.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/kubo.nix b/nixos/tests/kubo.nix
index 9fba5e2d1f3c..3ea7c894ab3a 100644
--- a/nixos/tests/kubo.nix
+++ b/nixos/tests/kubo.nix
@@ -55,8 +55,15 @@ import ./make-test-python.nix ({ pkgs, ...} : {
     # Workaround: using CID Version 1 avoids that.
     ipfs_hash = fuse.succeed(
         "echo fnord3 | ipfs --api /ip4/127.0.0.1/tcp/2324 add --quieter --cid-version=1"
-    )
+    ).strip()
+
+    fuse.succeed(f"cat /ipfs/{ipfs_hash} | grep fnord3")
+
+    # Force Kubo to crash and wait for it to restart
+    # Tests the unmounting of /ipns and /ipfs
+    fuse.systemctl("kill --signal=SIGKILL ipfs.service")
+    fuse.wait_for_unit("ipfs.service", timeout = 30)
 
-    fuse.succeed(f"cat /ipfs/{ipfs_hash.strip()} | grep fnord3")
+    fuse.succeed(f"cat /ipfs/{ipfs_hash} | grep fnord3")
   '';
 })
