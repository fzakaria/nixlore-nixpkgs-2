From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] reportlab: Move Pillow into propagatedBuildInputs
Date: Fri, 17 Feb 2023 08:20:13 +0000
Message-ID: <216761.patch.0b64d7bab822@nixpkgs.nixlore.dev>
In-Reply-To: <216761@nixpkgs.nixlore.dev>
References: <216761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216761/commits/0b64d7bab822c4cf40cd6f2bbd5e2456e7021214
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pillow needs to be available at runtime, as it is a Python package.
---
 pkgs/development/python-modules/reportlab/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/reportlab/default.nix b/pkgs/development/python-modules/reportlab/default.nix
index 81aa02c6349d..29c1fc3b3802 100644
--- a/pkgs/development/python-modules/reportlab/default.nix
+++ b/pkgs/development/python-modules/reportlab/default.nix
@@ -25,7 +25,9 @@ in buildPythonPackage rec {
 
   nativeCheckInputs = [ glibcLocales ];
 
-  buildInputs = [ ft pillow ];
+  buildInputs = [ ft ];
+  
+  propagatedBuildInputs = [ pillow ];
 
   postPatch = ''
     substituteInPlace setup.py \
