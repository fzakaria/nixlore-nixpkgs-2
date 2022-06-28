From: "Max" <max@privatevoid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/ipfs: Simplify FUSE test
Date: Tue, 28 Jun 2022 17:01:07 +0000
Message-ID: <179463.patch.754b9ff77e56@nixpkgs.nixlore.dev>
In-Reply-To: <179463@nixpkgs.nixlore.dev>
References: <179463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179463/commits/754b9ff77e56e1d63ca5f36e7c8f6316693f2eb8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Luflosi <Luflosi@users.noreply.github.com>
(cherry picked from commit 664dab95743b9e11402d41dbedb1c8da6af163f6)
---
 nixos/tests/ipfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/ipfs.nix b/nixos/tests/ipfs.nix
index 1fd0ef9d8bda..295a7b9c7273 100644
--- a/nixos/tests/ipfs.nix
+++ b/nixos/tests/ipfs.nix
@@ -51,7 +51,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
 
     # Test FUSE mountpoint
     ipfs_hash = fuse.succeed(
-        "echo fnord3 | ipfs --api /ip4/127.0.0.1/tcp/2324 add | awk '{ print $2 }'"
+        "echo fnord3 | ipfs --api /ip4/127.0.0.1/tcp/2324 add --quieter"
     )
 
     fuse.succeed(f"cat /ipfs/{ipfs_hash.strip()} | grep fnord3")
