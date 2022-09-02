From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flac: apply patch for ppc64
Date: Fri, 02 Sep 2022 15:36:37 +0000
Message-ID: <189480.patch.9380655f6da3@nixpkgs.nixlore.dev>
In-Reply-To: <189480@nixpkgs.nixlore.dev>
References: <189480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189480/commits/9380655f6da3b8e05ab2fa0dd6db9198c48c45de
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/flac/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/flac/default.nix b/pkgs/applications/audio/flac/default.nix
index 621804840bf0..f3252adb9d61 100644
--- a/pkgs/applications/audio/flac/default.nix
+++ b/pkgs/applications/audio/flac/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, fetchpatch, libogg }:
+{ lib, stdenv, fetchurl, fetchpatch, autoreconfHook, libogg }:
 
 stdenv.mkDerivation rec {
   pname = "flac";
@@ -9,6 +9,20 @@ stdenv.mkDerivation rec {
     sha256 = "0dz7am8kbc97a6afml1h4yp085274prg8j7csryds8m3fmz61w4g";
   };
 
+  patches = [
+    # Remove on next bump
+    (fetchpatch {
+      name = "flac-Add-POWER-AltiVec-VSX-checks.patch";
+      url = "https://github.com/xiph/flac/commit/d15bcf80a06bd5300e33d5f5c94d69fbf879f45a.patch";
+      sha256 = "sha256-Pex4zAZiP2WsHbZ3SmsDY+taN5jNLOItN2FaBa+mebM=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    # Needed for patching of configure.ac, can be removed on next bump
+    autoreconfHook
+  ];
+
   buildInputs = [ libogg ];
 
   #doCheck = true; # takes lots of time
