From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] moodle-dl: 2.1.2.5 -> 2.2.2.4
Date: Sun, 26 Feb 2023 05:01:22 +0000
Message-ID: <218375.patch.5c3161d664ea@nixpkgs.nixlore.dev>
In-Reply-To: <218375@nixpkgs.nixlore.dev>
References: <218375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218375/commits/5c3161d664ea5213ea2d0e92b9df88230fa3f9b2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/moodle-dl/default.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/networking/moodle-dl/default.nix b/pkgs/tools/networking/moodle-dl/default.nix
index 95140467f7a2..b4f3dfa0aaa6 100644
--- a/pkgs/tools/networking/moodle-dl/default.nix
+++ b/pkgs/tools/networking/moodle-dl/default.nix
@@ -2,29 +2,26 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "moodle-dl";
-  version = "2.1.2.5";
+  version = "2.2.2.4";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "1gc4037dwyi48h4vi0bam23rr7pfyn6jrz334radz0r6rk94y8lz";
+    hash = "sha256-76JU/uYJH7nVWCR+d8vvjYCCSMfe/8R9l756AmzZPHU=";
   };
 
-  # nixpkgs (and the GitHub upstream for readchar) are missing 2.0.1
-  postPatch = ''
-    substituteInPlace setup.py --replace 'readchar>=2.0.1' 'readchar>=2.0.0'
-  '';
-
   propagatedBuildInputs = with python3Packages; [
     sentry-sdk
     colorama
-    readchar
-    youtube-dl
+    yt-dlp
     certifi
     html2text
     requests
-    slixmpp
+    aioxmpp
   ];
 
+  # upstream has no tests
+  doCheck = false;
+
   meta = with lib; {
     homepage = "https://github.com/C0D3D3V/Moodle-Downloader-2";
     maintainers = [ maintainers.kmein ];
