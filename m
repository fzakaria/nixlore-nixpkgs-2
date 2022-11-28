From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iniparser: tweak include path for compatibility
Date: Mon, 28 Nov 2022 02:19:47 +0000
Message-ID: <203388.patch.ec6af01cb8eb@nixpkgs.nixlore.dev>
In-Reply-To: <203388@nixpkgs.nixlore.dev>
References: <203388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203388/commits/ec6af01cb8ebd6940c667c9d2faf8fd31711df75
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/iniparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/iniparser/default.nix b/pkgs/development/libraries/iniparser/default.nix
index 62deaeb1c281..f86a06323597 100644
--- a/pkgs/development/libraries/iniparser/default.nix
+++ b/pkgs/development/libraries/iniparser/default.nix
@@ -24,8 +24,8 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out/lib
 
-    mkdir -p $out/include
-    cp src/*.h $out/include
+    install -m 0755 -D -t $out/include/iniparser/ src/*.h
+    ln -s $out/include/iniparser/*.h $out/include
 
     mkdir -p $out/share/doc/${pname}-${version}
     for i in AUTHORS INSTALL LICENSE README.md; do
