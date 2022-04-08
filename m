From: "cyber-murmel" <marble@chaoscomputer.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-libgpiod: add python3 to nativeBuildInputs; add to PYTHONPATH; resolves #166049
Date: Fri, 08 Apr 2022 12:58:15 +0000
Message-ID: <167867.patch.6b8ee0b825f8@nixpkgs.nixlore.dev>
In-Reply-To: <167867@nixpkgs.nixlore.dev>
References: <167867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167867/commits/6b8ee0b825f80b833dbfe9978d625287637db052
X-GitHub-Login: cyber-murmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgpiod/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libgpiod/default.nix b/pkgs/development/libraries/libgpiod/default.nix
index ccf1c4703647..5e35c12ad432 100644
--- a/pkgs/development/libraries/libgpiod/default.nix
+++ b/pkgs/development/libraries/libgpiod/default.nix
@@ -3,7 +3,7 @@
 , enablePython ? false, python3, ncurses }:
 
 stdenv.mkDerivation rec {
-  pname = "libgpiod";
+  pname = lib.optionals enablePython "${python3.libPrefix}-" + "libgpiod";
   version = "1.6.3";
 
   src = fetchurl {
@@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
     autoconf-archive
     pkg-config
     autoreconfHook
+  ] ++ lib.optionals enablePython [
+    python3
   ];
 
   configureFlags = [
@@ -30,6 +32,10 @@ stdenv.mkDerivation rec {
     "--prefix=${placeholder "out"}"
   ] ++ lib.optional enablePython "--enable-bindings-python";
 
+  postInstall = lib.optionals enablePython ''
+    export PYTHONPATH="$out/${python3.sitePackages}:$PYTHONPATH"
+  '';
+
   meta = with lib; {
     description = "C library and tools for interacting with the linux GPIO character device";
     longDescription = ''
