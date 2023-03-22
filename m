From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] openjpeg: remove libdeflate from buildInputs
Date: Wed, 22 Mar 2023 10:36:52 +0000
Message-ID: <222518.patch.eb3cb597c3a2@nixpkgs.nixlore.dev>
In-Reply-To: <222518@nixpkgs.nixlore.dev>
References: <222518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222518/commits/eb3cb597c3a234be8085f49ff4d01fc872eb0cf0
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libdeflate is a dependency of libtiff which pkg-config expects seeing,
and openjpeg doesn't use libdeflate directly (aside from libtiff) [1]

As it is now added to the propagatedBuildInputs of the
Remove from the buildInputs of reverse-dependent packages.

1: https://packages.debian.org/source/buster/openjpeg2
---
 pkgs/development/libraries/openjpeg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openjpeg/default.nix b/pkgs/development/libraries/openjpeg/default.nix
index 5c6d6b8a1346..50098de03ddf 100644
--- a/pkgs/development/libraries/openjpeg/default.nix
+++ b/pkgs/development/libraries/openjpeg/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkg-config ];
 
-  buildInputs = [ libdeflate libpng libtiff zlib lcms2 ]
+  buildInputs = [ libpng libtiff zlib lcms2 ]
     ++ lib.optionals jpipServerSupport [ curl fcgi ]
     ++ lib.optional (jpipLibSupport) jdk;
 
