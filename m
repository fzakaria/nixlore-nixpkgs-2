From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] remove unneccecary substitute and aarch64 platform check
Date: Sun, 30 May 2021 23:14:57 +0000
Message-ID: <125004.patch.b62962b2746a@nixpkgs.nixlore.dev>
In-Reply-To: <125004@nixpkgs.nixlore.dev>
References: <125004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125004/commits/b62962b2746ac9b21d5d22583cd30e1bbdb63964
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/lowdown/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
index 2de00702a388..8c55985a404c 100644
--- a/pkgs/tools/typesetting/lowdown/default.nix
+++ b/pkgs/tools/typesetting/lowdown/default.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ which ]
     ++ lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ];
 
+  preConfigure = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64)
+    "echo 'HAVE_SANDBOX_INIT=0' > configure.local";
+
   configurePhase = ''
     runHook preConfigure
     ./configure PREFIX=''${!outputDev} \
@@ -24,17 +27,12 @@ stdenv.mkDerivation rec {
   '';
 
   # Fix lib extension so that fixDarwinDylibNames detects it
-  postInstall = lib.optionalString (stdenv.isDarwin && !stdenv.isAarch64) ''
+  postInstall = lib.optionalString (stdenv.isDarwin) ''
     mv $lib/lib/liblowdown.{so,dylib}
   '';
 
   patches = lib.optional (!stdenv.hostPlatform.isStatic) ./shared.patch;
 
-  patchPhase = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
-    substituteInPlace main.c \
-      --replace '#elif HAVE_SANDBOX_INIT' '#elif 0'
-  '';
-
   doInstallCheck = stdenv.hostPlatform == stdenv.buildPlatform;
   installCheckPhase = "echo '# TEST' > test.md; $out/bin/lowdown test.md";
 
