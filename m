From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] criterion: remove redundant checkTarget
Date: Tue, 31 Jan 2023 12:06:07 +0000
Message-ID: <213763.patch.47bbbb2a62b8@nixpkgs.nixlore.dev>
In-Reply-To: <213763@nixpkgs.nixlore.dev>
References: <213763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213763/commits/47bbbb2a62b8a638bde17c7d4604d59d190cde29
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"test" is the default value used by the Ninja setup hook.
---
 pkgs/development/libraries/criterion/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
index 810b3a2aa8ff..9b3304f6012f 100644
--- a/pkgs/development/libraries/criterion/default.nix
+++ b/pkgs/development/libraries/criterion/default.nix
@@ -30,7 +30,6 @@ stdenv.mkDerivation rec {
   nativeCheckInputs = with python3Packages; [ cram ];
 
   doCheck = true;
-  checkTarget = "test";
 
   postPatch = ''
     patchShebangs ci/isdir.py src/protocol/gen-pb.py
