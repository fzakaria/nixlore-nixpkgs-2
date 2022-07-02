From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] a52dec: fix -fno-common build by removing 'inline' keyword clobber
Date: Sat, 02 Jul 2022 16:16:10 +0000
Message-ID: <179922.patch.0cdc80acfe76@nixpkgs.nixlore.dev>
In-Reply-To: <179922@nixpkgs.nixlore.dev>
References: <179922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179922/commits/0cdc80acfe763a4518207ba5b370a3fa232e9e52
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/a52dec/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/a52dec/default.nix b/pkgs/development/libraries/a52dec/default.nix
index 921e90e3025a..d3a77fd73e3b 100644
--- a/pkgs/development/libraries/a52dec/default.nix
+++ b/pkgs/development/libraries/a52dec/default.nix
@@ -9,6 +9,10 @@ stdenv.mkDerivation rec {
     sha256 = "oh1ySrOzkzMwGUNTaH34LEdbXfuZdRPu9MJd5shl7DM=";
   };
 
+  # Trigger build failure on darwin to test a fix for it.
+  # TODO: remove me before the review.
+  NIX_CFLAGS_COMPILE = "-fno-common";
+
   configureFlags = [
     "--enable-shared"
   ];
