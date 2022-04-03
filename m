From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imlib2: add some key reverse-dependencies to passthru.tests
Date: Sun, 03 Apr 2022 19:58:54 +0000
Message-ID: <167079.patch.4bc8d425f2c8@nixpkgs.nixlore.dev>
In-Reply-To: <167079@nixpkgs.nixlore.dev>
References: <167079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167079/commits/4bc8d425f2c8b1d537293e10e2e8bd9713d9d616
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/imlib2/default.nix | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/libraries/imlib2/default.nix b/pkgs/development/libraries/imlib2/default.nix
index 26f904b49b03..2790eaf460bb 100644
--- a/pkgs/development/libraries/imlib2/default.nix
+++ b/pkgs/development/libraries/imlib2/default.nix
@@ -9,6 +9,15 @@
 # https://github.com/NixOS/nixpkgs/pull/166452#issuecomment-1090725613
 , svgSupport ? !stdenv.isDarwin
 , heifSupport ? !stdenv.isDarwin
+
+# for passthru.tests
+, libcaca
+, diffoscopeMinimal
+, feh
+, icewm
+, openbox
+, fluxbox
+, enlightenment
 }:
 
 let
@@ -43,6 +52,17 @@ stdenv.mkDerivation rec {
 
   outputs = [ "bin" "out" "dev" ];
 
+  passthru.tests = {
+    inherit
+      libcaca
+      diffoscopeMinimal
+      feh
+      icewm
+      openbox
+      fluxbox
+      enlightenment;
+  };
+
   meta = with lib; {
     description = "Image manipulation library";
 
