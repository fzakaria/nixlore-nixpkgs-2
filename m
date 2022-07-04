From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] a52dec: disable inline clobber
Date: Mon, 04 Jul 2022 22:06:12 +0000
Message-ID: <180174.patch.a42e04d75014@nixpkgs.nixlore.dev>
In-Reply-To: <180174@nixpkgs.nixlore.dev>
References: <180174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180174/commits/a42e04d75014383fe9157ba0f9e23597ed1220b7
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/a52dec/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/a52dec/default.nix b/pkgs/development/libraries/a52dec/default.nix
index 921e90e3025a..28e8fbd75b5b 100644
--- a/pkgs/development/libraries/a52dec/default.nix
+++ b/pkgs/development/libraries/a52dec/default.nix
@@ -9,7 +9,10 @@ stdenv.mkDerivation rec {
     sha256 = "oh1ySrOzkzMwGUNTaH34LEdbXfuZdRPu9MJd5shl7DM=";
   };
 
+  NIX_CFLAGS_COMPILE = "-fno-common";
+
   configureFlags = [
+    # TODO: disable 'inline' clobber
     "--enable-shared"
   ];
 
