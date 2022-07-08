From: "Alexander Kiselyov" <aleksandr.kiselyov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] p4est: fixed versioning
Date: Fri, 08 Jul 2022 15:48:25 +0000
Message-ID: <180737.patch.7f8839bca399@nixpkgs.nixlore.dev>
In-Reply-To: <180737@nixpkgs.nixlore.dev>
References: <180737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180737/commits/7f8839bca399c114dcf00a374c85050e86a11909
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`.tarball_version` generation moved to `autoreconfPhase`: previously it
was created during `configurePhase`, i.e. after
`build-aux/git-version-gen` was called. It led to `P4EST_VERSION` being
`UNKNOWN`.
---
 pkgs/development/libraries/science/math/p4est/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/p4est/default.nix b/pkgs/development/libraries/science/math/p4est/default.nix
index c38b0d623bac..55c0113733e6 100644
--- a/pkgs/development/libraries/science/math/p4est/default.nix
+++ b/pkgs/development/libraries/science/math/p4est/default.nix
@@ -31,8 +31,10 @@ stdenv.mkDerivation {
   postPatch = ''
     sed -i -e "s:\(^\s*ACLOCAL_AMFLAGS.*\)\s@P4EST_SC_AMFLAGS@\s*$:\1 -I ${p4est-sc}/share/aclocal:" Makefile.am
   '';
-  preConfigure = ''
+  preAutoreconf = ''
     echo "2.8.0" > .tarball-version
+  '';
+  preConfigure = ''
     ${if mpiSupport then "unset CC" else ""}
   '';
 
