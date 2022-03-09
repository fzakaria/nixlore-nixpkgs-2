From: "Maximilian Wende" <dasisdormax@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] astc-encoder: patch files to use a fixed build year
Date: Wed, 09 Mar 2022 11:56:33 +0000
Message-ID: <163436.patch.80f8c652832a@nixpkgs.nixlore.dev>
In-Reply-To: <163436@nixpkgs.nixlore.dev>
References: <163436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163436/commits/80f8c652832aef407c85a069c06ccdc3d0bfb931
X-GitHub-Login: dasisdormax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build year is included in the help output.
See the discussion in #162133.
---
 pkgs/tools/graphics/astc-encoder/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/graphics/astc-encoder/default.nix b/pkgs/tools/graphics/astc-encoder/default.nix
index 09b442d59d9d..cecc52b9df2d 100644
--- a/pkgs/tools/graphics/astc-encoder/default.nix
+++ b/pkgs/tools/graphics/astc-encoder/default.nix
@@ -46,6 +46,12 @@ gccStdenv.mkDerivation rec {
     "-DCMAKE_BUILD_TYPE=Release"
   ];
 
+  # Set a fixed build year to display within help output (otherwise, it would be 1980)
+  postPatch = ''
+    substituteInPlace Source/cmake_core.cmake \
+      --replace 'string(TIMESTAMP astcencoder_YEAR "%Y")' 'set(astcencoder_YEAR "2022")'
+  '';
+
   # Link binaries into environment and provide 'astcenc' link
   postInstall = ''
     mv $out/astcenc $out/bin
