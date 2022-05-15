From: "Markus Wamser" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sun, 15 May 2022 21:28:38 +0000
Message-ID: <173197.patch.63104fa467ee@nixpkgs.nixlore.dev>
In-Reply-To: <173197@nixpkgs.nixlore.dev>
References: <173197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173197/commits/63104fa467eef7bfece4d0db30111e8078ee68e2
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/cpp-ipfs-http-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/cpp-ipfs-http-client/default.nix b/pkgs/development/libraries/cpp-ipfs-http-client/default.nix
index fd578e073a4e..44fcbe5463cb 100644
--- a/pkgs/development/libraries/cpp-ipfs-http-client/default.nix
+++ b/pkgs/development/libraries/cpp-ipfs-http-client/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation {
   pname = "cpp-ipfs-http-client";
-  version = "2022-01-30";
+  version = "unstable-2022-01-30";
 
   src = fetchFromGitHub {
     owner = "vasild";
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
   patches = [ ./unvendor-nlohmann-json.patch ];
 
   postPatch = ''
-  substituteInPlace CMakeLists.txt \
+    substituteInPlace CMakeLists.txt \
       --replace '# Fetch "JSON for Modern C++"' "include_directories(${nlohmann_json}/include)"
   '';
 
