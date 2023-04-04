From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] singularity-tools.buildImage: unify storeDir access
Date: Tue, 04 Apr 2023 11:15:13 +0000
Message-ID: <224636.patch.97eccd85b892@nixpkgs.nixlore.dev>
In-Reply-To: <224636@nixpkgs.nixlore.dev>
References: <224636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224636/commits/97eccd85b892660fb263cd17fb6f4a96765df9f9
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/singularity-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
index 88cefa15c54c..945c973ac4b4 100644
--- a/pkgs/build-support/singularity-tools/default.nix
+++ b/pkgs/build-support/singularity-tools/default.nix
@@ -65,7 +65,7 @@ rec {
             ''}
 
             # Build /bin and copy across closure
-            mkdir -p bin ./${builtins.storeDir}
+            mkdir -p bin ./${storeDir}
             for f in $(cat $layerClosure) ; do
               cp -ar $f ./$f
             done
