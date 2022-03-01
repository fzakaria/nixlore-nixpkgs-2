From: "Peter Neuroth" <pet.v.ne@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup! clightning: add darwin support
Date: Tue, 01 Mar 2022 16:50:44 +0000
Message-ID: <162395.patch.324f0a4e76cc@nixpkgs.nixlore.dev>
In-Reply-To: <162395@nixpkgs.nixlore.dev>
References: <162395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162395/commits/324f0a4e76cc1c2ce42179fc58d2bdd043deb089
X-GitHub-Login: nepet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/clightning/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/clightning/default.nix b/pkgs/applications/blockchains/clightning/default.nix
index c51a2ced056c..b6f149e3a7f1 100644
--- a/pkgs/applications/blockchains/clightning/default.nix
+++ b/pkgs/applications/blockchains/clightning/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   # when building on darwin we need dawin.cctools to provide the correct libtool
   # as libwally-core detects the host as darwin and tries to add the -static
   # option to libtool, also we have to add the modified gsed package.
-  nativeBuildInputs = [ autogen autoconf automake gettext pkg-config py3 unzip which ] 
+  nativeBuildInputs = [ autogen autoconf automake gettext pkg-config py3 unzip which ]
     ++ lib.optionals stdenv.isDarwin [ darwin.cctools ] ++ [ libtool ];
 
   buildInputs = [ gmp libsodium sqlite zlib ];
