From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] banking: 0.4.0 -> 0.5.1
Date: Thu, 30 Jun 2022 17:30:30 +0000
Message-ID: <179731.patch.649c644ba841@nixpkgs.nixlore.dev>
In-Reply-To: <179731@nixpkgs.nixlore.dev>
References: <179731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179731/commits/649c644ba84193f8ef2ee12291a61296901cf457
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/banking/default.nix | 24 ++++----------------
 1 file changed, 5 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/office/banking/default.nix b/pkgs/applications/office/banking/default.nix
index 07ce23a215e8..7e397bdb76b8 100644
--- a/pkgs/applications/office/banking/default.nix
+++ b/pkgs/applications/office/banking/default.nix
@@ -17,34 +17,17 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "banking";
-  version = "0.4.0";
+  version = "0.5.1";
   format = "other";
 
   src = fetchFromGitLab {
     owner = "tabos";
     repo = "banking";
     rev = version;
-    sha256 = "sha256-VGNCSirQslRfLIFeo375BNlHujoNXm+s55Ty+hB+ZRI=";
+    sha256 = "sha256-tZlBpDcwQ/aWroP2sFQBZcvmBD26PiY7q/8xFA8GnVc=";
   };
 
-  patches = [
-    # Fix build with meson 0.61
-    # https://gitlab.com/tabos/banking/-/merge_requests/90
-    (fetchpatch {
-      url = "https://gitlab.com/tabos/banking/-/commit/c3cc9afc380fe666ae6e331aa8a97659c60397a4.patch";
-      sha256 = "r9n9l47XU4Tg4U5sfiFdGkbG8QB7O4ol9CB1ya06yOc=";
-    })
-    # fix build with libadwaita 1.0.0
-    (fetchpatch {
-      url = "https://gitlab.com/tabos/banking/-/commit/27ac4a89ba6047005d43de71a469ef30d1fda8b5.patch";
-      hash = "sha256-dpDjdYf3gDsyFMTfGes+x27yUxKEnKjLulJxX2encG0=";
-    })
-  ];
-
   postPatch = ''
-    substituteInPlace meson_post_install.py \
-      --replace gtk-update-icon-cache gtk4-update-icon-cache
-
     patchShebangs meson_post_conf.py meson_post_install.py
   '';
 
@@ -70,12 +53,15 @@ python3.pkgs.buildPythonApplication rec {
     fints
     mt-940
     pygobject3
+    pysqlitecipher
+    schwifty
   ];
 
   meta = with lib; {
     description = "Banking application for small screens";
     homepage = "https://tabos.gitlab.io/projects/banking/";
     license = licenses.gpl3Plus;
+    mainProgram = "org.tabos.banking";
     maintainers = with maintainers; [ dotlambda ];
   };
 }
