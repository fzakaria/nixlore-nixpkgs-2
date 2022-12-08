From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.protobuf: avoid build platform references
Date: Thu, 08 Dec 2022 22:27:58 +0000
Message-ID: <205199.patch.4039dbd3ddba@nixpkgs.nixlore.dev>
In-Reply-To: <205199@nixpkgs.nixlore.dev>
References: <205199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205199/commits/4039dbd3ddbad55734d98430a581c91506587cd7
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This packages has build-platform protobuf in propagatedNativeBuildInputs,
therefore it must use split outputs to avoid adding build-platform dependencies
to the runtime closure when cross-compiling.
---
 pkgs/development/python-modules/protobuf/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
index 8df8bb7c4a7d..68177357ca6d 100644
--- a/pkgs/development/python-modules/protobuf/default.nix
+++ b/pkgs/development/python-modules/protobuf/default.nix
@@ -41,6 +41,8 @@ buildPythonPackage {
     fi
   '';
 
+  outputs = [ "out" "dev" ];
+
   buildInputs = [ protobuf ];
 
   propagatedNativeBuildInputs = [
