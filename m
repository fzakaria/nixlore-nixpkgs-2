From: "Guillaume Girol" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/ihatemoney/default.nix
Date: Sun, 23 Jan 2022 19:15:53 +0000
Message-ID: <156350.patch.177f8cac9bd9@nixpkgs.nixlore.dev>
In-Reply-To: <156350@nixpkgs.nixlore.dev>
References: <156350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156350/commits/177f8cac9bd9e035027203f37d066e77694040f0
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../python-modules/ihatemoney/default.nix           | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/ihatemoney/default.nix b/pkgs/development/python-modules/ihatemoney/default.nix
index 752452233b73..4fe56c616146 100644
--- a/pkgs/development/python-modules/ihatemoney/default.nix
+++ b/pkgs/development/python-modules/ihatemoney/default.nix
@@ -95,15 +95,10 @@ buildPythonPackage rec {
   ];
 
   postPatch = ''
-    # upstream performed the update without needing to patch the code
-    # the original patch does not apply, sadly
-    # https://github.com/spiral-project/ihatemoney/pull/912
-    substituteInPlace setup.cfg --replace "Flask-WTF>=0.14.3,<1" "Flask-WTF>=0.14.3,<2"
-    # https://github.com/spiral-project/ihatemoney/pull/986
-    substituteInPlace setup.cfg --replace "SQLAlchemy>=1.3.0,<1.4" "SQLAlchemy>=1.3.0,<1.5"
-    # enabled by the patch above, remove on next release
-    substituteInPlace setup.cfg --replace "WTForms>=2.3.1,<2.4" "WTForms"
-
+    substituteInPlace setup.cfg \
+      --replace "Flask-WTF>=0.14.3,<1" "Flask-WTF>=0.14.3,<2" \
+      --replace "SQLAlchemy>=1.3.0,<1.4" "SQLAlchemy>=1.3.0,<1.5" \
+      --replace "WTForms>=2.3.1,<2.4" "WTForms"
   '';
 
   checkInputs = [
