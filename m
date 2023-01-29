From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddcutil: 1.3.2 -> 1.4.1
Date: Sun, 29 Jan 2023 16:04:51 +0000
Message-ID: <213390.patch.18cc5e1818f2@nixpkgs.nixlore.dev>
In-Reply-To: <213390@nixpkgs.nixlore.dev>
References: <213390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213390/commits/18cc5e1818f205ffa857eac684dedce10bce575f
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ddcutil/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/ddcutil/default.nix b/pkgs/tools/misc/ddcutil/default.nix
index 7bf751652d4e..898f7aefabfe 100644
--- a/pkgs/tools/misc/ddcutil/default.nix
+++ b/pkgs/tools/misc/ddcutil/default.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenv
-, fetchurl
+, fetchFromGitHub
 , autoreconfHook
 , pkg-config
 , glib
@@ -15,11 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ddcutil";
-  version = "1.3.2";
+  version = "1.4.1";
 
-  src = fetchurl {
-    url = "http://www.ddcutil.com/tarballs/${pname}-${version}.tar.gz";
-    sha256 = "sha256-vZI7OquGjZ0koArdOWKkfFtfRzCvtXm8lGFCUklloEI=";
+  src = fetchFromGitHub {
+    owner = "rockowitz";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-y3mubdInYa4gpxhdw2JcRhnhd12O7jNq/oF3qoP82LU=";
   };
 
   nativeBuildInputs = [ autoreconfHook pkg-config ];
