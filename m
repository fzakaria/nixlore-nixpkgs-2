From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sourceHighlight: fix build on darwin
Date: Sat, 18 Sep 2021 18:29:52 +0000
Message-ID: <138451.patch.e2275b6527cc@nixpkgs.nixlore.dev>
In-Reply-To: <138451@nixpkgs.nixlore.dev>
References: <138451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138451/commits/e2275b6527cc50bf453283ac1cfd146749f91911
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clang has trouble compiling the tests, so re-disable
building them pending an upstream fix.
---
 pkgs/tools/text/source-highlight/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/source-highlight/default.nix b/pkgs/tools/text/source-highlight/default.nix
index 0732bf59c624..8817b7a09fda 100644
--- a/pkgs/tools/text/source-highlight/default.nix
+++ b/pkgs/tools/text/source-highlight/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--with-boost=${boost.out}" ];
 
-  doCheck = true;
+  doCheck = !stdenv.cc.isClang;
 
   enableParallelBuilding = true;
   # Upstream uses the same intermediate files in multiple tests, running
