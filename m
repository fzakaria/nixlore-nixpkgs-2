From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pacparser: 1.3.7 -> 1.4.0
Date: Fri, 30 Dec 2022 22:57:36 +0000
Message-ID: <208423.patch.b3ff252954fe@nixpkgs.nixlore.dev>
In-Reply-To: <208423@nixpkgs.nixlore.dev>
References: <208423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208423/commits/b3ff252954fe7c256cf67deac027d387cbe9ce0d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2019-25078 (and possibly other security related issues without CVE ID).

https://github.com/manugarg/pacparser/releases/tag/v1.4.0
https://github.com/manugarg/pacparser/releases/tag/v1.3.9
https://github.com/manugarg/pacparser/releases/tag/v1.3.8
(cherry picked from commit d6e3f5491b55c91c86e46b916416d074e6a5624f)
---
 pkgs/tools/networking/pacparser/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/networking/pacparser/default.nix b/pkgs/tools/networking/pacparser/default.nix
index ce639a4cbc79..c55a0dae34c3 100644
--- a/pkgs/tools/networking/pacparser/default.nix
+++ b/pkgs/tools/networking/pacparser/default.nix
@@ -1,12 +1,14 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
   pname = "pacparser";
-  version = "1.3.7";
+  version = "1.4.0";
 
-  src = fetchurl {
-    url = "https://github.com/manugarg/pacparser/releases/download/${version}/${pname}-${version}.tar.gz";
-    sha256 = "0jfjm8lqyhdy9ny8a8icyd4rhclhfn608cr1i15jml82q8pyqj7b";
+  src = fetchFromGitHub {
+    owner = "manugarg";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-XtYXUqmBnsqI+0b7Dnynni544d49z1eGH8ihAAqQe7Q=";
   };
 
   makeFlags = [ "NO_INTERNET=1" ];
@@ -21,7 +23,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "A library to parse proxy auto-config (PAC) files";
-    homepage = "http://pacparser.manugarg.com/";
+    homepage = "https://pacparser.manugarg.com/";
     license = licenses.lgpl3;
     platforms = platforms.linux;
     maintainers = with maintainers; [ abbradar ];
