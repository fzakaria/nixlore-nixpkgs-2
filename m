From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlitecpp: move gtest from checkInputs to buildInputs, fix cross compilation
Date: Sat, 13 Aug 2022 12:36:51 +0000
Message-ID: <186440.patch.1dd266483b82@nixpkgs.nixlore.dev>
In-Reply-To: <186440@nixpkgs.nixlore.dev>
References: <186440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186440/commits/1dd266483b82fc7ae26e3cd26a2b381103941da5
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sqlitecpp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/sqlitecpp/default.nix b/pkgs/development/libraries/sqlitecpp/default.nix
index 60724aaa8046..ff2556d12479 100644
--- a/pkgs/development/libraries/sqlitecpp/default.nix
+++ b/pkgs/development/libraries/sqlitecpp/default.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake ];
-  checkInputs = [ cppcheck gtest ];
-  buildInputs = [ sqlite ];
+  checkInputs = [ cppcheck ];
+  buildInputs = [ sqlite gtest ];
   doCheck = true;
 
   cmakeFlags = [
