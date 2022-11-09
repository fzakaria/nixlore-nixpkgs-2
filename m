From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stunnel: use a stable source url
Date: Wed, 09 Nov 2022 10:10:10 +0000
Message-ID: <200360.patch.8e77b8f92493@nixpkgs.nixlore.dev>
In-Reply-To: <200360@nixpkgs.nixlore.dev>
References: <200360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200360/commits/8e77b8f9249318e91892c39f02bf0792da2ae8c9
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous url on https://www.stunnel.org/archive/ only works with the
latest version of stunnel, making stunnel impossible to build as soon as
a new release has been made (which is frequent enough for stable versions
of nixpkgs)

This ftp url apparently contains all the archives, and the hash are the
same, so the link can just be updated without side effects

Fixes: #200288
---
 pkgs/tools/networking/stunnel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/stunnel/default.nix b/pkgs/tools/networking/stunnel/default.nix
index 244dd3bbcdc0..092b32e66888 100644
--- a/pkgs/tools/networking/stunnel/default.nix
+++ b/pkgs/tools/networking/stunnel/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "5.67";
 
   src = fetchurl {
-    url    = "https://www.stunnel.org/archive/${lib.versions.major version}.x/${pname}-${version}.tar.gz";
+    url    = "ftp://ftp.stunnel.org/stunnel/archive/${lib.versions.major version}.x/${pname}-${version}.tar.gz";
     sha256 = "3086939ee6407516c59b0ba3fbf555338f9d52f459bcab6337c0f00e91ea8456";
     # please use the contents of "https://www.stunnel.org/downloads/stunnel-${version}.tar.gz.sha256",
     # not the output of `nix-prefetch-url`
