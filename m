From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! iroh: init at 0.1.0
Date: Sun, 30 Oct 2022 17:12:04 +0000
Message-ID: <198678.patch.00c21a7528b2@nixpkgs.nixlore.dev>
In-Reply-To: <198678@nixpkgs.nixlore.dev>
References: <198678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198678/commits/00c21a7528b29582d9b1a58bbf3062c840557d96
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/iroh/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/iroh/default.nix b/pkgs/applications/networking/iroh/default.nix
index 3fdd92d79394..10e07131b3a8 100644
--- a/pkgs/applications/networking/iroh/default.nix
+++ b/pkgs/applications/networking/iroh/default.nix
@@ -62,11 +62,8 @@ rustPlatform.buildRustPackage rec {
   '';
 
   checkFlags = [
-    "--skip=node::tests::test_fetch_providers_grpc_dht"
-    "--skip=node::tests::test_fetch_providers_mem_dht"
-    "--skip=node::tests::test_fetch_providers_uds_dht"
-    "--skip=resolver::tests::test_resolve_dnslink"
-    "--skip=resolver::tests::test_resolve_txt_record"
+    "--skip=node::tests::test_fetch_providers_"
+    "--skip=resolver::tests::test_resolve_"
     "--skip=lock::test::test_locks"
   ];
 
@@ -75,6 +72,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/n0-computer/iroh";
     changelog = "https://github.com/n0-computer/iroh/blob/v${version}/CHANGELOG.md";
     license = with licenses; [ asl20 mit ];
-    maintainers = with maintainers; [ _0x4A6F ];
+    maintainers = with maintainers; [ _0x4A6F flokli ];
   };
 }
