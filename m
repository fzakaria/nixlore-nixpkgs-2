From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sun, 28 Aug 2022 11:51:02 +0000
Message-ID: <188617.patch.a5a90c4edd89@nixpkgs.nixlore.dev>
In-Reply-To: <188617@nixpkgs.nixlore.dev>
References: <188617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188617/commits/a5a90c4edd89ce060afad1537e1c1da35e318536
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/qdrant/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/search/qdrant/default.nix b/pkgs/servers/search/qdrant/default.nix
index 0dd836db900e..60d20aa0ea55 100644
--- a/pkgs/servers/search/qdrant/default.nix
+++ b/pkgs/servers/search/qdrant/default.nix
@@ -4,6 +4,7 @@
 , protobuf
 , stdenv
 }:
+
 rustPlatform.buildRustPackage rec {
   pname = "qdrant";
   version = "0.9.1";
@@ -11,7 +12,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "qdrant";
     repo = "qdrant";
-    rev = "refs/tags/v${version}"; # just v${version} fails to unpack as there is a branch of the same name
+    rev = "refs/tags/v${version}";
     sha256 = "sha256-rOIWiSpAqIUf2V9BMMTZqF/urz754pZV4yHav26dxqY=";
   };
 
