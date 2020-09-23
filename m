From: "Hannes Weisbach" <hannes.weisbach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cmake: classify libraries in /usr/lib as system libraries
Date: Wed, 23 Sep 2020 13:40:06 +0000
Message-ID: <98565.patch.05d59672652b@nixpkgs.nixlore.dev>
In-Reply-To: <98565@nixpkgs.nixlore.dev>
References: <98565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98565/commits/05d59672652bd170ed27c6ec81a33470307a399d
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is only relevant for App Bundle builds on macOS. For an App Bundle
every non-system runtime dependency gets copied recursively into the App Bundle
to make a standalone distributable package.
The replacement of every occurence of '/usr' by '/var/empty' by Nix thwarts App
Bundle builds, because libraries in /usr/lib do not get correctly classified as
system libraries.
This patch reverts this single path name back to '/usr/lib', so that packaging
App Bundles on macOS works. FYI: within CMake the occurence is also guarded by
an 'if(APPLE)' statement.
---
 pkgs/development/tools/build-managers/cmake/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
index d38f42e4b338..6aabd50958cf 100644
--- a/pkgs/development/tools/build-managers/cmake/default.nix
+++ b/pkgs/development/tools/build-managers/cmake/default.nix
@@ -70,6 +70,12 @@ stdenv.mkDerivation rec {
   # CC_FOR_BUILD and CXX_FOR_BUILD are used to bootstrap cmake
   + ''
     configureFlags="--parallel=''${NIX_BUILD_CORES:-1} CC=$CC_FOR_BUILD CXX=$CXX_FOR_BUILD $configureFlags"
+  ''
+  # Detect dylibs in /usr/lib as system libraries on Darwin to correctly build App bundles
+  + stdenv.lib.optionalString stdenv.isDarwin ''
+    substituteInPlace Modules/GetPrerequisites.cmake --replace \
+      "if(resolved_file MATCHES \"^(/System/Library/|/var/empty/lib/)\")" \
+      "if(resolved_file MATCHES \"^(/System/Library/|/usr/lib/)\")"
   '';
 
   configureFlags = [
