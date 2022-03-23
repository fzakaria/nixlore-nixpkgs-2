From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 23 Mar 2022 18:54:32 +0000
Message-ID: <165483.patch.d252b804df70@nixpkgs.nixlore.dev>
In-Reply-To: <165483@nixpkgs.nixlore.dev>
References: <165483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165483/commits/d252b804df70482598f8bf157928e57ad4453158
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/ocm/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/ocm/default.nix b/pkgs/applications/networking/cluster/ocm/default.nix
index 458d08a5dfed..1bacd8510dc4 100644
--- a/pkgs/applications/networking/cluster/ocm/default.nix
+++ b/pkgs/applications/networking/cluster/ocm/default.nix
@@ -15,7 +15,7 @@ buildGoModule rec {
 
   # Tests expect the binary to be located in the root directory.
   preCheck = ''
-    cp $GOPATH/bin/ocm ocm
+    ln -s $GOPATH/bin/ocm ocm
   '';
 
   passthru.tests.version = testVersion {
@@ -28,6 +28,5 @@ buildGoModule rec {
     license = licenses.asl20;
     homepage = "https://github.com/openshift-online/ocm-cli";
     maintainers = with maintainers; [ stehessel ];
-    platforms = platforms.unix;
   };
 }
