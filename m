From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cbqn: install headers and shared library
Date: Fri, 30 Dec 2022 17:50:36 +0000
Message-ID: <208389.patch.2f3f2c82c885@nixpkgs.nixlore.dev>
In-Reply-To: <208389@nixpkgs.nixlore.dev>
References: <208389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208389/commits/2f3f2c82c885685c0be594d0b055ed3cbdf61a22
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful for embedding CBQN and writing libraries that can be used
via the CBQN FFI.
---
 .../interpreters/bqn/cbqn/default.nix         | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
index 6e4c18c961ef..195ebe55893e 100644
--- a/pkgs/development/interpreters/bqn/cbqn/default.nix
+++ b/pkgs/development/interpreters/bqn/cbqn/default.nix
@@ -5,6 +5,8 @@
 , bqn-path ? null
 , mbqn-source ? null
 , enableReplxx ? false
+  # No support for macOS' .dylib on the CBQN side
+, enableLibcbqn ? stdenv.hostPlatform.isLinux
 , libffi
 , pkg-config
 }:
@@ -59,6 +61,14 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optional enableReplxx "REPLXX=1";
 
+  buildFlags = [
+    # interpreter binary
+    "o3"
+  ] ++ lib.optionals enableLibcbqn [
+    # embeddable interpreter as a shared lib
+    "shared-o3"
+  ];
+
   preBuild = ''
     # Purity: avoids git downloading bytecode files
     mkdir -p build/bytecodeLocal/gen
@@ -76,6 +86,12 @@ stdenv.mkDerivation rec {
     makeFlagsArray+=(LD_LIBS="-ldl -lffi")
   '';
 
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
+
   installPhase = ''
      runHook preInstall
 
@@ -84,7 +100,12 @@ stdenv.mkDerivation rec {
      # note guard condition for case-insensitive filesystems
      [ -e $out/bin/bqn ] || ln -s $out/bin/BQN $out/bin/bqn
      [ -e $out/bin/cbqn ] || ln -s $out/bin/BQN $out/bin/cbqn
-
+  ''
+  + lib.optionalString enableLibcbqn ''
+     install -Dm644 include/bqnffi.h -t "$dev/include"
+     install -Dm755 libcbqn${stdenv.hostPlatform.extensions.sharedLibrary} -t "$lib/lib"
+  ''
+  + ''
      runHook postInstall
   '';
 
