From: "Karmanyaah Malhotra" <karmanyaah.git@malhotra.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/kubo: reenable FUSE test with workaround
Date: Tue, 31 Jan 2023 17:38:59 +0000
Message-ID: <213816.patch.28949db47e56@nixpkgs.nixlore.dev>
In-Reply-To: <213816@nixpkgs.nixlore.dev>
References: <213816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213816/commits/28949db47e56fa276bcc8f25fd9482a8c4eb155e
X-GitHub-Login: karmanyaahm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update comment notice on broken fuse

Co-authored-by: Luflosi <Luflosi@users.noreply.github.com>
---
 nixos/tests/kubo.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/kubo.nix b/nixos/tests/kubo.nix
index 94aa24a9204f..9fba5e2d1f3c 100644
--- a/nixos/tests/kubo.nix
+++ b/nixos/tests/kubo.nix
@@ -50,12 +50,13 @@ import ./make-test-python.nix ({ pkgs, ...} : {
     machine.succeed("test ! -e /var/lib/ipfs/")
 
     # Test FUSE mountpoint
+    # The FUSE mount functionality is broken as of v0.13.0 and v0.17.0.
+    # See https://github.com/ipfs/kubo/issues/9044.
+    # Workaround: using CID Version 1 avoids that.
     ipfs_hash = fuse.succeed(
-        "echo fnord3 | ipfs --api /ip4/127.0.0.1/tcp/2324 add --quieter"
+        "echo fnord3 | ipfs --api /ip4/127.0.0.1/tcp/2324 add --quieter --cid-version=1"
     )
 
-    # The FUSE mount functionality is broken as of v0.13.0.
-    # See https://github.com/ipfs/kubo/issues/9044.
-    # fuse.succeed(f"cat /ipfs/{ipfs_hash.strip()} | grep fnord3")
+    fuse.succeed(f"cat /ipfs/{ipfs_hash.strip()} | grep fnord3")
   '';
 })
