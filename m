From: "Ross Light" <ross@zombiezen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cre2: propagate re2 input
Date: Sat, 02 Sep 2023 21:00:45 +0000
Message-ID: <252995.patch.b6c6499344bb@nixpkgs.nixlore.dev>
In-Reply-To: <252995@nixpkgs.nixlore.dev>
References: <252995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252995/commits/b6c6499344bbfab7c8573546584d2da007c6e75a
X-GitHub-Login: zombiezen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cre2/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/cre2/default.nix b/pkgs/development/libraries/cre2/default.nix
index d85843a54f7c7..97e67a1e38c73 100644
--- a/pkgs/development/libraries/cre2/default.nix
+++ b/pkgs/development/libraries/cre2/default.nix
@@ -17,7 +17,8 @@ stdenv.mkDerivation rec {
     libtool
     pkg-config
   ];
-  buildInputs = [ re2 texinfo ];
+  buildInputs = [ texinfo ];
+  propagatedBuildInputs = [ re2 ];
 
   NIX_LDFLAGS="-lre2 -lpthread";
 
