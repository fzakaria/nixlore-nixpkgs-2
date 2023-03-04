From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trealla: only put valgrind in checkInputs if not darwin
Date: Sat, 04 Mar 2023 21:13:04 +0000
Message-ID: <219568.patch.3b068791c71a@nixpkgs.nixlore.dev>
In-Reply-To: <219568@nixpkgs.nixlore.dev>
References: <219568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219568/commits/3b068791c71ade39f5486693798380b5008301b3
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/trealla/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/trealla/default.nix b/pkgs/development/interpreters/trealla/default.nix
index 94cc6577998e..7e7196282bd2 100644
--- a/pkgs/development/interpreters/trealla/default.nix
+++ b/pkgs/development/interpreters/trealla/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ xxd ];
   buildInputs = [ readline openssl libffi ];
-  checkInputs = [ valgrind ];
+  checkInputs = lib.optionals (!stdenv.isDarwin) [ valgrind ];
   enableParallelBuilding = true;
 
   installPhase = ''
