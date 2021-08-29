From: "Joseph Crail" <jbcrail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Simplify installation
Date: Sun, 29 Aug 2021 05:01:53 +0000
Message-ID: <136078.patch.ced0c6103538@nixpkgs.nixlore.dev>
In-Reply-To: <136078@nixpkgs.nixlore.dev>
References: <136078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136078/commits/ced0c6103538404c04066dc6a1665465d9b8de35
X-GitHub-Login: jbcrail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also installs the man page.
---
 pkgs/development/tools/misc/dwz/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/development/tools/misc/dwz/default.nix b/pkgs/development/tools/misc/dwz/default.nix
index eeabf729a5c2..807ebc2241f9 100644
--- a/pkgs/development/tools/misc/dwz/default.nix
+++ b/pkgs/development/tools/misc/dwz/default.nix
@@ -11,14 +11,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ elfutils ];
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/bin"
-    cp dwz "$out/bin"
-
-    runHook postInstall
-  '';
+  makeFlags = [ "prefix=${placeholder "out"}" ];
 
   meta = with lib; {
     homepage = "https://sourceware.org/dwz/";
