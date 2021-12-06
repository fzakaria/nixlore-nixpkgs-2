From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rav1e: switch to checkType debug
Date: Mon, 06 Dec 2021 06:28:43 +0000
Message-ID: <148894.patch.ddaafeeebc2c@nixpkgs.nixlore.dev>
In-Reply-To: <148894@nixpkgs.nixlore.dev>
References: <148894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148894/commits/ddaafeeebc2c7bfaa437bef19675d752a5b4b30a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/xiph/rav1e/issues/2851
---
 pkgs/tools/video/rav1e/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/video/rav1e/default.nix b/pkgs/tools/video/rav1e/default.nix
index d6fc422b4cd4..bbf1e81a83d3 100644
--- a/pkgs/tools/video/rav1e/default.nix
+++ b/pkgs/tools/video/rav1e/default.nix
@@ -16,6 +16,8 @@ in rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ nasm cargo-c ];
   buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
 
+  checkType = "debug";
+
   postBuild = ''
     cargo cbuild --release --frozen --prefix=${placeholder "out"} --target ${rustTargetPlatformSpec}
   '';
