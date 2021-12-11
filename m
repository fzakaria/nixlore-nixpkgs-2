From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] python3.pkgs.bsdiff4: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:26 +0000
Message-ID: <150251.patch.0f4c5c1e33b1@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/0f4c5c1e33b1e6d769d5506b320ff3e5d3cb2900
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/bsdiff4/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bsdiff4/default.nix b/pkgs/development/python-modules/bsdiff4/default.nix
index cbc75ef2843f..a661d61504a5 100644
--- a/pkgs/development/python-modules/bsdiff4/default.nix
+++ b/pkgs/development/python-modules/bsdiff4/default.nix
@@ -1,15 +1,17 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 }:
 
 buildPythonPackage rec {
   pname = "bsdiff4";
   version = "1.2.1";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "87cffc7522effdda03fd1564b212ad2279c0af50d16c3e65776f80acb6705d4b";
+  src = fetchFromGitHub {
+     owner = "ilanschnell";
+     repo = "bsdiff4";
+     rev = "1.2.1";
+     sha256 = "0can34y5gmmi2c5bifyvj8a838gqdllpq1hdcb4h4d31r2q1gzgd";
   };
 
   checkPhase = ''
