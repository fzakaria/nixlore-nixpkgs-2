From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c-ares: ensure passthru.tests' curl is built with c-ares support
Date: Thu, 31 Aug 2023 23:40:36 +0000
Message-ID: <252653.patch.f167d8e7b8e6@nixpkgs.nixlore.dev>
In-Reply-To: <252653@nixpkgs.nixlore.dev>
References: <252653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252653/commits/f167d8e7b8e678e35e4f8e7fef1ff4da3da223d2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kinda pointless otherwise

(cherry picked from commit 9f6dad5ab33d8994d4c09917b564dbc55482b39c)
---
 pkgs/development/libraries/c-ares/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/c-ares/default.nix b/pkgs/development/libraries/c-ares/default.nix
index a48b6f4fa7f53..b8201f8ce5c6c 100644
--- a/pkgs/development/libraries/c-ares/default.nix
+++ b/pkgs/development/libraries/c-ares/default.nix
@@ -32,7 +32,8 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   passthru.tests = {
-    inherit curl grpc;
+    inherit grpc;
+    curl = (curl.override { c-aresSupport = true; }).tests.withCheck;
   };
 
   meta = with lib; {
