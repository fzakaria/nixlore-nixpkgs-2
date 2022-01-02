From: "lunik1" <ch.gpg@themaw.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megacmd: fix 'AM_INIT_AUTOMAKE expanded multiple times' build error
Date: Sun, 02 Jan 2022 22:18:51 +0000
Message-ID: <153272.patch.f1ddf8849347@nixpkgs.nixlore.dev>
In-Reply-To: <153272@nixpkgs.nixlore.dev>
References: <153272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153272/commits/f1ddf8849347eff58bd6f9fbc8709f2b2095d0ed
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

megacmd fails to build with autoconf >=1.16.5, where this became
an error

closes #153230
---
 pkgs/applications/misc/megacmd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/megacmd/default.nix b/pkgs/applications/misc/megacmd/default.nix
index 9a8d26cc70ef..3e206730c4e2 100644
--- a/pkgs/applications/misc/megacmd/default.nix
+++ b/pkgs/applications/misc/megacmd/default.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , autoconf
-, automake
+, automake115x
 , c-ares
 , cryptopp
 , curl
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     autoconf
-    automake
+    automake115x
     libtool
     pkg-config
   ];
