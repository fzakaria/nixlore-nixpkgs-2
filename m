From: "Vaci" <vaci@vaci.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ekam: add build rules
Date: Mon, 15 May 2023 15:48:39 +0000
Message-ID: <232061.patch.b403d41c84d7@nixpkgs.nixlore.dev>
In-Reply-To: <232061@nixpkgs.nixlore.dev>
References: <232061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232061/commits/b403d41c84d7d4e677976d261d02c3e7486934b8
X-GitHub-Login: vaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/ekam/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/build-managers/ekam/default.nix b/pkgs/development/tools/build-managers/ekam/default.nix
index 9247a2b21302..ec98a5ca60a5 100644
--- a/pkgs/development/tools/build-managers/ekam/default.nix
+++ b/pkgs/development/tools/build-managers/ekam/default.nix
@@ -46,6 +46,9 @@ stdenv.mkDerivation {
     mkdir $out
     cp -r bin $out
 
+    mkdir --parents $out/share/ekam
+    cp -r src/ekam/rules $out/share/ekam
+
     # Remove capnproto tools; there's a separate nix package for that.
     rm $out/bin/capnp*
     # Don't distribute ekam-bootstrap, which is not needed outside this build.
