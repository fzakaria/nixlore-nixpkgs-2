From: "storvik" <petterstorvik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] clpm: set platform support
Date: Wed, 27 Oct 2021 13:59:05 +0000
Message-ID: <143163.patch.6342c815e3e1@nixpkgs.nixlore.dev>
In-Reply-To: <143163@nixpkgs.nixlore.dev>
References: <143163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143163/commits/6342c815e3e1f082ec7319c6b37f4d4ebd2e70e2
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 not supported as SBCL with linkable feature does not
support it.
---
 pkgs/development/tools/clpm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
index c82f73c4f9b2..53fc548df53c 100644
--- a/pkgs/development/tools/clpm/default.nix
+++ b/pkgs/development/tools/clpm/default.nix
@@ -62,6 +62,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.clpm.dev/";
     license = licenses.bsd2;
     maintainers = [ maintainers.petterstorvik ];
-    platforms = platforms.linux;
+    platforms = [ "i686-linux" "x86_64-linux" ];
   };
 }
