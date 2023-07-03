From: "Hugh O'Brien" <github@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fpattern: fix: skip dev output, use explicit repo name
Date: Mon, 03 Jul 2023 05:27:57 +0000
Message-ID: <241217.patch.d183e16cb130@nixpkgs.nixlore.dev>
In-Reply-To: <241217@nixpkgs.nixlore.dev>
References: <241217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241217/commits/d183e16cb1306aeb76fdb6ccec9b8b72b3273364
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fpattern/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/fpattern/default.nix b/pkgs/development/libraries/fpattern/default.nix
index b0ab2c3d2cea..e1b75f025c89 100644
--- a/pkgs/development/libraries/fpattern/default.nix
+++ b/pkgs/development/libraries/fpattern/default.nix
@@ -3,19 +3,18 @@
 stdenv.mkDerivation (finalAttrs: {
   version = "1.9";
   pname = "fpattern";
-  outputs = [ "out" "dev" ];
 
   src = fetchFromGitHub {
     owner = "Loadmaster";
-    repo = finalAttrs.pname;
+    repo = "fpattern";
     rev = "v${finalAttrs.version}";
     hash = "sha256-/QvMQCmoocaXfDm3/c3IAPyfZqR6d7IiJ9UoFKZTpVI=";
   };
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out $dev/include
-    cp *.c *.h $dev/include
+    mkdir -p $out/include
+    cp *.c *.h $out/include
     runHook postInstall
   '';
 
