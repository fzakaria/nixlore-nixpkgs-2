From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/54] darwin.CF: Add pre-/postBuild hooks to buildPhase
Date: Wed, 09 Jun 2021 22:27:47 +0000
Message-ID: <126411.patch.25962d6d6dd6@nixpkgs.nixlore.dev>
In-Reply-To: <126411@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411/commits/25962d6d6dd6f6020210669f7fab89917d6c9793
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix b/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix
index d16cc3a12c7c..bfe862eb3957 100644
--- a/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix
+++ b/pkgs/os-specific/darwin/swift-corelibs/corefoundation.nix
@@ -73,7 +73,13 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
-  buildPhase = "ninja -j $NIX_BUILD_CORES";
+  buildPhase = ''
+    runHook preBuild
+
+    ninja -j $NIX_BUILD_CORES
+
+    runHook postBuild
+  '';
 
   # TODO: their build system sorta kinda can do this, but it doesn't seem to work right now
   # Also, this includes a bunch of private headers in the framework, which is not what we want
