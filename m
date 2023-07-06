From: "Lauren Yim" <cherryblossom0001234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gping: fix darwin build
Date: Thu, 06 Jul 2023 01:48:38 +0000
Message-ID: <241798.patch.4fe42fcbc927@nixpkgs.nixlore.dev>
In-Reply-To: <241798@nixpkgs.nixlore.dev>
References: <241798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241798/commits/4fe42fcbc927d8e496e487a1843c4d9ddb1aeabc
X-GitHub-Login: cherryblossom000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iputils is only supported on Linux. I tested building gping on
x86_64-darwin without the iputils native check input and it worked.
---
 pkgs/tools/networking/gping/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/gping/default.nix b/pkgs/tools/networking/gping/default.nix
index 2994112a2910..e97bf6ec86b3 100644
--- a/pkgs/tools/networking/gping/default.nix
+++ b/pkgs/tools/networking/gping/default.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = lib.optionals stdenv.isDarwin [ libiconv Security ];
 
-  nativeCheckInputs = [ iputils ];
+  nativeCheckInputs = lib.optionals stdenv.isLinux [ iputils ];
 
   doInstallCheck = true;
   installCheckPhase = ''
