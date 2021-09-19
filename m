From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] qshowdiff: switch to fetchFromGitHub
Date: Sun, 19 Sep 2021 21:01:46 +0000
Message-ID: <138573.patch.4b951f0a6fbd@nixpkgs.nixlore.dev>
In-Reply-To: <138573@nixpkgs.nixlore.dev>
References: <138573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138573/commits/4b951f0a6fbd656a546f69e2ced3a58eeade8868
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/qshowdiff/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/text/qshowdiff/default.nix b/pkgs/tools/text/qshowdiff/default.nix
index 251427f03c5b..8396e39e6d1c 100644
--- a/pkgs/tools/text/qshowdiff/default.nix
+++ b/pkgs/tools/text/qshowdiff/default.nix
@@ -1,12 +1,14 @@
-{lib, stdenv, fetchurl, qt4, perl, pkg-config }:
+{ lib, stdenv, fetchFromGitHub, qt4, perl, pkg-config }:
 
 stdenv.mkDerivation rec {
   pname = "qshowdiff";
   version = "1.2";
 
-  src = fetchurl {
-    url = "https://github.com/danfis/qshowdiff/archive/v${version}.tar.gz";
-    sha256 = "027959xbzvi5c2w9y1x122sr5i26k9mvp43banz2wln6gd860n1a";
+  src = fetchFromGitHub {
+    owner = "danfis";
+    repo = "qshowdiff";
+    rev = "v${version}";
+    sha256 = "g3AWQ6/LSF59ztzdgNuLi+8d6fFTPiC9z0yXMdPdB5U=";
   };
 
   nativeBuildInputs = [ pkg-config ];
