From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <1771332+vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorscan: util-linux is only a dependency on linux platforms
Date: Mon, 19 Jun 2023 14:36:49 +0000
Message-ID: <238591.patch.0c6cc3524469@nixpkgs.nixlore.dev>
In-Reply-To: <238591@nixpkgs.nixlore.dev>
References: <238591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238591/commits/0c6cc3524469570d27253ea556c42c472a9ef183
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is needed for FAT_RUNTIME
---
 pkgs/development/libraries/vectorscan/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/vectorscan/default.nix b/pkgs/development/libraries/vectorscan/default.nix
index 20fe3c93b9f1..03aec03ad656 100644
--- a/pkgs/development/libraries/vectorscan/default.nix
+++ b/pkgs/development/libraries/vectorscan/default.nix
@@ -23,9 +23,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     ragel
-    util-linux
     python3
-  ];
+  ] ++ lib.optional stdenv.isLinux util-linux;
 
   buildInputs = [
     boost
