From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pdfstudio2023: init at 2023.0.3 pdfstudio2022: 2022.2.4 -> 2022.2.5 pdfstudio2021: 2021.2.1 -> 2022.2.2 pdfstudioviewer: 2022.2.4 -> 2023.0.3
Date: Fri, 09 Jun 2023 20:23:13 +0000
Message-ID: <236917.patch.3055084aaf59@nixpkgs.nixlore.dev>
In-Reply-To: <236917@nixpkgs.nixlore.dev>
References: <236917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236917/commits/3055084aaf59bbb2f7cda45c4b274754e9d6b207
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pdfstudio/default.nix | 16 +++++++++++++---
 pkgs/top-level/all-packages.nix              |  4 ++++
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
index b6787ce0adf1..2caaa359be6a 100644
--- a/pkgs/applications/misc/pdfstudio/default.nix
+++ b/pkgs/applications/misc/pdfstudio/default.nix
@@ -11,7 +11,7 @@
 { lib
 , stdenv
 , program ? "pdfstudio"
-, year ? "2022"
+, year ? "2023"
 , fetchurl
 , callPackage
 , jdk11
@@ -31,13 +31,13 @@ in
 {
   pdfstudioviewer = callPackage ./common.nix rec {
     inherit desktopName pname program year;
-    version = "${year}.2.4";
+    version = "${year}.0.1";
     longDescription = ''
       PDF Studio Viewer is an easy to use, full-featured PDF editing software. This is the free edition. For the standard/pro edition, see the package pdfstudio.
     '';
     src = fetchurl {
       url = "https://download.qoppa.com/pdfstudioviewer/PDFStudioViewer_linux64.deb";
-      sha256 = "sha256-QXNsH1T+ItV3s9r8CnwgRUo1mhVbe8LkEun9gUmlVQg=";
+      sha256 = "sha256-afRhx9VCVRFUJoUnqs1bzF0yXpz3yEgLiFjMRB9xvsk=";
     };
     jdk = jdk17;
   };
@@ -67,4 +67,14 @@ in
     ];
     jdk = jdk17;
   };
+
+  pdfstudio2023 = callPackage ./common.nix rec {
+    inherit desktopName longDescription pname program year;
+    version = "${year}.0.1";
+    src = fetchurl {
+      url = "https://download.qoppa.com/pdfstudio/v${year}/PDFStudio_v${dot2dash version}_linux64.deb";
+      sha256 = "sha256-WGl9D4JQNPs73jlpmITYFuupUFl0/4Po524M/8EaABk=";
+    };
+    jdk = jdk17;
+  };
 }.${pname}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c67d4fb18d51..c5956c12bd33 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29326,6 +29326,10 @@ with pkgs;
     year = "2022";
   };
 
+  pdfstudio2023 = callPackage ../applications/misc/pdfstudio {
+    year = "2023";
+  };
+
   pdfstudioviewer = callPackage ../applications/misc/pdfstudio {
     program = "pdfstudioviewer";
   };
