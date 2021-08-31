From: "Anton Tayanovskyy" <anton@pulumi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix syntax
Date: Tue, 31 Aug 2021 15:36:55 +0000
Message-ID: <136304.patch.f33fee8d4750@nixpkgs.nixlore.dev>
In-Reply-To: <136304@nixpkgs.nixlore.dev>
References: <136304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136304/commits/f33fee8d475090b482759f1ce2c9b18952c14ac0
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
index 78e20a0f82d7..8993588ddb6a 100644
--- a/pkgs/tools/admin/pulumi/default.nix
+++ b/pkgs/tools/admin/pulumi/default.nix
@@ -4,6 +4,8 @@ with lib;
 
 let
   data = import ./data.nix {};
+  wrap = stdenv.isLinux && !preserveLdLibraryPath;
+
 in stdenv.mkDerivation {
   pname = "pulumi";
   version = data.version;
@@ -17,11 +19,11 @@ in stdenv.mkDerivation {
   installPhase = ''
     mkdir -p $out/bin
     cp * $out/bin/
-  '' + optionalString (stdenv.isLinux && !preserveLdLibraryPath) pres''
+  '' + optionalString wrap ''
     wrapProgram $out/bin/pulumi --set LD_LIBRARY_PATH "${stdenv.cc.cc.lib}/lib"
   '';
 
-  nativeBuildInputs = optionals stdenv.isLinux [ autoPatchelfHook makeWrapper ];
+  nativeBuildInputs = optionals wrap [ autoPatchelfHook makeWrapper ];
 
   meta = {
     homepage = "https://pulumi.io/";
