From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] linuxwave: update to use buildZigPackage
Date: Wed, 05 Jul 2023 18:39:46 +0000
Message-ID: <241741.patch.142f6c3b3424@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741/commits/142f6c3b3424e78d1675f19598017c095eda122a
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/linuxwave/default.nix | 31 ++------------------------
 1 file changed, 2 insertions(+), 29 deletions(-)

diff --git a/pkgs/tools/audio/linuxwave/default.nix b/pkgs/tools/audio/linuxwave/default.nix
index 0b8bcc6ca331..b662121e250c 100644
--- a/pkgs/tools/audio/linuxwave/default.nix
+++ b/pkgs/tools/audio/linuxwave/default.nix
@@ -5,7 +5,7 @@
 , zig
 }:
 
-stdenv.mkDerivation rec {
+zig.buildZigPackage rec {
   pname = "linuxwave";
   version = "0.1.4";
 
@@ -19,37 +19,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     installShellFiles
-    zig
   ];
 
-  postConfigure = ''
-    export XDG_CACHE_HOME=$(mktemp -d)
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    zig build -Drelease-safe -Dcpu=baseline
-
-    runHook postBuild
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-
-    zig build test
-
-    runHook postCheck
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    zig build -Drelease-safe -Dcpu=baseline --prefix $out install
-
+  postInstall = ''
     installManPage man/linuxwave.1
-
-    runHook postInstall
   '';
 
   meta = with lib; {
