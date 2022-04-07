From: "Raymen Scholten" <raymenscholten@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Move libunwind to buildInputs
Date: Thu, 07 Apr 2022 18:04:54 +0000
Message-ID: <167749.patch.4ed91442a1d8@nixpkgs.nixlore.dev>
In-Reply-To: <167749@nixpkgs.nixlore.dev>
References: <167749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167749/commits/4ed91442a1d81cf051bb76440a0daf10aad42bfc
X-GitHub-Login: raymens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/stellar-core/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/stellar-core/default.nix b/pkgs/applications/blockchains/stellar-core/default.nix
index 10cc5622566e..f89ad0eb7800 100644
--- a/pkgs/applications/blockchains/stellar-core/default.nix
+++ b/pkgs/applications/blockchains/stellar-core/default.nix
@@ -13,7 +13,9 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ automake autoconf git libtool pkg-config ripgrep libunwind ];
+  nativeBuildInputs = [ automake autoconf git libtool pkg-config ripgrep ];
+
+  buildInputs = [ libunwind ];
 
   propagatedBuildInputs = [ bison flex postgresql ];
 
