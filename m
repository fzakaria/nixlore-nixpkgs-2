From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] taskwarrior: 2.5.1 -> 2.5.2
Date: Mon, 07 Dec 2020 09:50:30 +0000
Message-ID: <106156.patch.3d3d94872ce9@nixpkgs.nixlore.dev>
In-Reply-To: <106156@nixpkgs.nixlore.dev>
References: <106156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106156/commits/3d3d94872ce927a80187a41f938e35858a30faf6
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/misc/taskwarrior/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/taskwarrior/default.nix b/pkgs/applications/misc/taskwarrior/default.nix
index 67f2fd8927bd..e18b8d697fd8 100644
--- a/pkgs/applications/misc/taskwarrior/default.nix
+++ b/pkgs/applications/misc/taskwarrior/default.nix
@@ -1,16 +1,17 @@
-{ stdenv, fetchurl, cmake, libuuid, gnutls }:
+{ stdenv, fetchFromGitHub, cmake, libuuid, gnutls }:
 
 stdenv.mkDerivation rec {
   pname = "taskwarrior";
-  version = "2.5.1";
+  version = "2.5.2";
 
-  src = fetchurl {
-    url = "https://taskwarrior.org/download/task-${version}.tar.gz";
-    sha256 = "059a9yc58wcicc6xxsjh1ph7k2yrag0spsahp1wqmsq6h7jwwyyq";
+  src = fetchFromGitHub {
+    owner = "GothenburgBitFactory";
+    repo = "taskwarrior";
+    rev = "v${version}";
+    sha256 = "0jv5b56v75qhdqbrfsddfwizmbizcsv3mn8gp92nckwlx9hrk5id";
+    fetchSubmodules = true;
   };
 
-  patches = [ ./0001-bash-completion-quote-pattern-argument-to-grep.patch ];
-
   nativeBuildInputs = [ cmake libuuid gnutls ];
 
   postInstall = ''
