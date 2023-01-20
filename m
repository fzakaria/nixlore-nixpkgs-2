From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onefetch: fix build
Date: Fri, 20 Jan 2023 07:39:48 +0000
Message-ID: <211733.patch.bc51ed0d22e3@nixpkgs.nixlore.dev>
In-Reply-To: <211733@nixpkgs.nixlore.dev>
References: <211733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211733/commits/bc51ed0d22e3d0b1e8632ade621c8d57f7657705
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 62e3072db680bc19d143cc19eed58bdc5b47f0aa)
---
 pkgs/tools/misc/onefetch/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/misc/onefetch/default.nix b/pkgs/tools/misc/onefetch/default.nix
index 8311290feb84..a32ea4c6315e 100644
--- a/pkgs/tools/misc/onefetch/default.nix
+++ b/pkgs/tools/misc/onefetch/default.nix
@@ -1,6 +1,7 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+, fetchpatch
 , cmake
 , installShellFiles
 , pkg-config
@@ -30,6 +31,14 @@ rustPlatform.buildRustPackage rec {
     ./zstd-pkg-config.patch
   ];
 
+  patches = [
+    (fetchpatch {
+      name = "use-iso-time-for-snapshot-tests";
+      url = "https://github.com/o2sh/onefetch/commit/b8b0320d2d271bb10053403092833a26e57134d1.patch";
+      hash = "sha256-LnC+UCvSwMePC4jBjrTKnbyypNvHHNevB2v4y+hv8Pc=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake installShellFiles pkg-config ];
 
   buildInputs = [ zstd ]
