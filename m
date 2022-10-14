From: "Giulio De Pasquale" <github@depasquale.giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libvorbis: Add comment on -mno-ieee-fp flag strip
Date: Fri, 14 Oct 2022 12:57:38 +0000
Message-ID: <195968.patch.84f8cd27ad0c@nixpkgs.nixlore.dev>
In-Reply-To: <195968@nixpkgs.nixlore.dev>
References: <195968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195968/commits/84f8cd27ad0c11ccd58005e35dd6c9aad2a9a840
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvorbis/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libvorbis/default.nix b/pkgs/development/libraries/libvorbis/default.nix
index aa8763d6d67b..42e7328a8ec1 100644
--- a/pkgs/development/libraries/libvorbis/default.nix
+++ b/pkgs/development/libraries/libvorbis/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  # strip -mno-ieee-fp flag from configure and configure.ac when using
+  # clang as the flag is not recognized by the compiler
   preConfigure = lib.optionalString (stdenv.cc.isClang or false) ''
     sed s/\-mno\-ieee\-fp// -i {configure,configure.ac}
   '';
