From: "jz8132543" <i@dora.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] postgresql15Packages.repmgr: 5.3.2 -> 5.4.0
Date: Fri, 19 May 2023 16:35:22 +0000
Message-ID: <232856.patch.611a5c04bbfc@nixpkgs.nixlore.dev>
In-Reply-To: <232856@nixpkgs.nixlore.dev>
References: <232856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232856/commits/611a5c04bbfcc2da3bdec991b713297d2dc19fc4
X-GitHub-Login: jz8132543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/repmgr.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/repmgr.nix b/pkgs/servers/sql/postgresql/ext/repmgr.nix
index cea30841708b..94d6084cc751 100644
--- a/pkgs/servers/sql/postgresql/ext/repmgr.nix
+++ b/pkgs/servers/sql/postgresql/ext/repmgr.nix
@@ -6,6 +6,8 @@
 , zlib
 , readline
 , flex
+, curl
+, json_c
 }:
 
 stdenv.mkDerivation rec {
@@ -21,7 +23,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ flex ];
 
-  buildInputs = [ postgresql openssl zlib readline ];
+  buildInputs = [ postgresql openssl zlib readline curl json_c ];
 
   installPhase = ''
     mkdir -p $out/{bin,lib,share/postgresql/extension}
