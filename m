From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] reportlab: Move Pillow into propagatedBuildInputs
Date: Sun, 02 Apr 2023 01:05:28 +0000
Message-ID: <224298.patch.db9d37012c03@nixpkgs.nixlore.dev>
In-Reply-To: <224298@nixpkgs.nixlore.dev>
References: <224298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224298/commits/db9d37012c039099ca89fbe82da436eef2378a68
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pillow needs to be available at runtime, as it is a Python package.

(cherry picked from commit 0b64d7bab822c4cf40cd6f2bbd5e2456e7021214)
---
 pkgs/development/python-modules/reportlab/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/reportlab/default.nix b/pkgs/development/python-modules/reportlab/default.nix
index 7a58aaddaace..c3025b6b6f7c 100644
--- a/pkgs/development/python-modules/reportlab/default.nix
+++ b/pkgs/development/python-modules/reportlab/default.nix
@@ -25,7 +25,9 @@ in buildPythonPackage rec {
 
   checkInputs = [ glibcLocales ];
 
-  buildInputs = [ ft pillow ];
+  buildInputs = [ ft ];
+  
+  propagatedBuildInputs = [ pillow ];
 
   postPatch = ''
     substituteInPlace setup.py \
