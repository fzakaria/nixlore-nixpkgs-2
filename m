From: "James Carragher" <james@carragher.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] makeWrapper -> nativeBuildInputs
Date: Tue, 27 Sep 2022 14:51:17 +0000
Message-ID: <193191.patch.45437ac05102@nixpkgs.nixlore.dev>
In-Reply-To: <193191@nixpkgs.nixlore.dev>
References: <193191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193191/commits/45437ac051023a2b2a8912bfd716de087f67135c
X-GitHub-Login: jcarrag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/react-native-debugger/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/react-native-debugger/default.nix b/pkgs/development/tools/react-native-debugger/default.nix
index 380b40ca2f0f..534b97b79011 100644
--- a/pkgs/development/tools/react-native-debugger/default.nix
+++ b/pkgs/development/tools/react-native-debugger/default.nix
@@ -74,8 +74,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-/uVXMVrVS7n4/mqz6IlKkk63hy67fn9KRjZ1wP5MHB0=";
   };
 
-  buildInputs = [ makeWrapper ];
-  nativeBuildInputs = [ unzip ];
+  nativeBuildInputs = [ makeWrapper unzip ];
   buildCommand = ''
     shopt -s extglob
     mkdir -p $out
