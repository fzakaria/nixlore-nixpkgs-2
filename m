From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onefetch: fix build
Date: Wed, 18 Jan 2023 23:27:23 +0000
Message-ID: <211480.patch.62e3072db680@nixpkgs.nixlore.dev>
In-Reply-To: <211480@nixpkgs.nixlore.dev>
References: <211480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211480/commits/62e3072db680bc19d143cc19eed58bdc5b47f0aa
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/onefetch/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/misc/onefetch/default.nix b/pkgs/tools/misc/onefetch/default.nix
index 0bb36774dcb2..934ef186ba1c 100644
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
