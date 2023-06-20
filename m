From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxen: mark broken
Date: Tue, 20 Jun 2023 22:44:12 +0000
Message-ID: <238841.patch.0e76255e204b@nixpkgs.nixlore.dev>
In-Reply-To: <238841@nixpkgs.nixlore.dev>
References: <238841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238841/commits/0e76255e204bb8371607c21cae1069bf2c5b92ab
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`oxen` fails to build for more than a year: https://hydra.nixos.org/build/224480125
---
 pkgs/applications/blockchains/oxen/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/oxen/default.nix b/pkgs/applications/blockchains/oxen/default.nix
index 53c3a156d5e1..a8948d7df5a1 100644
--- a/pkgs/applications/blockchains/oxen/default.nix
+++ b/pkgs/applications/blockchains/oxen/default.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     platforms = platforms.all;
     maintainers = [ maintainers.viric ];
-    broken = stdenv.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/oxen.x86_64-darwin
+    # Fails to build on gcc-10 due to boost being built with gcc-12.
+    broken = true;
   };
 }
