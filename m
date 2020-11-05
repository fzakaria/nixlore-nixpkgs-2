From: "Masanori Ogino" <167209+omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use substituteInPlace as per comment by veprbl.
Date: Thu, 05 Nov 2020 05:37:44 +0000
Message-ID: <102861.patch.34e630550b49@nixpkgs.nixlore.dev>
In-Reply-To: <102861@nixpkgs.nixlore.dev>
References: <102861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102861/commits/34e630550b49b1174cc8b3badaeb7a3b2e0c8b44
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Masanori Ogino <167209+omasanori@users.noreply.github.com>
---
 pkgs/applications/science/math/maxima/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/maxima/default.nix b/pkgs/applications/science/math/maxima/default.nix
index db5962efbe5b..1bf7d16f2904 100644
--- a/pkgs/applications/science/math/maxima/default.nix
+++ b/pkgs/applications/science/math/maxima/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation ({
   ];
 
   postPatch = ''
-    sed -e 's|/usr/bin/env perl|${perl}/bin/perl|' -i doc/info/Makefile.am
+    substituteInPlace doc/info/Makefile.am --replace "/usr/bin/env perl" "${perl}/bin/perl"
   '';
 
   postInstall = ''
