From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] rapidfuzz-cpp: disable tests when cross compiling
Date: Fri, 07 Apr 2023 04:47:02 +0000
Message-ID: <225103.patch.4f8d22c137d0@nixpkgs.nixlore.dev>
In-Reply-To: <225103@nixpkgs.nixlore.dev>
References: <225103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225103/commits/4f8d22c137d0244dbd30e0c3b57d8004dca8b2c2
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/rapidfuzz-cpp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/rapidfuzz-cpp/default.nix b/pkgs/development/libraries/rapidfuzz-cpp/default.nix
index d1524024dd4e..9cde99b69f06 100644
--- a/pkgs/development/libraries/rapidfuzz-cpp/default.nix
+++ b/pkgs/development/libraries/rapidfuzz-cpp/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     catch2_3
   ];
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   meta = {
     description = "Rapid fuzzy string matching in C++ using the Levenshtein Distance";
