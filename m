From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gamenetworkingsockets: propagate OpenSSL
Date: Sun, 17 Oct 2021 11:04:30 +0000
Message-ID: <141975.patch.fed58f03b766@nixpkgs.nixlore.dev>
In-Reply-To: <141975@nixpkgs.nixlore.dev>
References: <141975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141975/commits/fed58f03b766d3ac26df0d30d6766d0cfbb1e9bc
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to propagate OpenSSL for using CMake's find_package.
---
 pkgs/development/libraries/gamenetworkingsockets/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gamenetworkingsockets/default.nix b/pkgs/development/libraries/gamenetworkingsockets/default.nix
index bb049013c3cb..8fcb5b2230e0 100644
--- a/pkgs/development/libraries/gamenetworkingsockets/default.nix
+++ b/pkgs/development/libraries/gamenetworkingsockets/default.nix
@@ -18,7 +18,8 @@ stdenv.mkDerivation rec {
   # tmp home for go
   preBuild = "export HOME=\"$TMPDIR\"";
 
-  buildInputs = [ protobuf openssl ];
+  buildInputs = [ protobuf ];
+  propagatedBuildInputs = [ openssl ];
 
   meta = with lib; {
     description = "GameNetworkingSockets is a basic transport layer for games";
