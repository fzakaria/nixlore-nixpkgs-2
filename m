From: "Stefan Tatschner" <stefan@rumpelsepp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] writefreely: Add missing openssl dependency
Date: Wed, 17 May 2023 12:40:14 +0000
Message-ID: <232416.patch.8431b5c1824b@nixpkgs.nixlore.dev>
In-Reply-To: <232416@nixpkgs.nixlore.dev>
References: <232416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232416/commits/8431b5c1824b6516a0d9fd595a5d5bf1911ad36c
X-GitHub-Login: rumpelsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/writefreely/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/writefreely/default.nix b/pkgs/applications/misc/writefreely/default.nix
index 1f9c048e71f4..917c4527ba9a 100644
--- a/pkgs/applications/misc/writefreely/default.nix
+++ b/pkgs/applications/misc/writefreely/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub, go-bindata }:
+{ lib, buildGoModule, fetchFromGitHub, go-bindata, openssl }:
 
 buildGoModule rec {
   pname = "writefreely";
@@ -14,6 +14,7 @@ buildGoModule rec {
   vendorSha256 = "sha256-IBer+8FP+IWWJPnaugr8zzQA9mSVFzP0Nofgl/PhtzQ=";
 
   nativeBuildInputs = [ go-bindata ];
+  buildInputs = [ openssl ];
 
   preBuild = ''
     make assets
@@ -29,6 +30,6 @@ buildGoModule rec {
     description = "Build a digital writing community";
     homepage = "https://github.com/writeas/writefreely";
     license = licenses.agpl3Only;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ rumpelsepp ];
   };
 }
