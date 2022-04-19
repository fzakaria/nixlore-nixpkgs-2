From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binutils: fix cross compilation from darwin
Date: Tue, 19 Apr 2022 16:26:27 +0000
Message-ID: <169345.patch.9568a7afef30@nixpkgs.nixlore.dev>
In-Reply-To: <169345@nixpkgs.nixlore.dev>
References: <169345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169345/commits/9568a7afef30d78eb422bf2a78c972d90c9f51b9
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libtool patch is required to correctly invoke the linker while
building, so it should depend on the build toolchain.
---
 pkgs/development/tools/misc/binutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index b593e8767614..93b018b0d8b0 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -110,7 +110,7 @@ stdenv.mkDerivation {
     texinfo
   ]
   ++ lib.optionals targetPlatform.isiOS [ autoreconfHook ]
-  ++ lib.optionals targetPlatform.isDarwin [ autoconf269 automake gettext libtool ]
+  ++ lib.optionals buildPlatform.isDarwin [ autoconf269 automake gettext libtool ]
   ++ lib.optionals targetPlatform.isVc4 [ flex ]
   ;
 
@@ -118,7 +118,7 @@ stdenv.mkDerivation {
 
   inherit noSysDirs;
 
-  preConfigure = (lib.optionalString targetPlatform.isDarwin ''
+  preConfigure = (lib.optionalString buildPlatform.isDarwin ''
     for i in */configure.ac; do
       pushd "$(dirname "$i")"
       echo "Running autoreconf in $PWD"
