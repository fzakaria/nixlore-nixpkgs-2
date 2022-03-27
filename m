From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] emacs.pkgs.plz: update description
Date: Sun, 27 Mar 2022 02:17:43 +0000
Message-ID: <165904.patch.e5f4b80b9a77@nixpkgs.nixlore.dev>
In-Reply-To: <165904@nixpkgs.nixlore.dev>
References: <165904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165904/commits/e5f4b80b9a77a541982ec14b8f49fe9788872523
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/plz/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/plz/default.nix b/pkgs/applications/editors/emacs/elisp-packages/plz/default.nix
index 9992fb877a9f..29f71d7f1580 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/plz/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/plz/default.nix
@@ -2,21 +2,29 @@
 
 trivialBuild {
   pname = "plz";
-  version = "unstable-2021-08-22";
+  version = "0.pre+date=2021-08-22";
 
   src = fetchFromGitHub {
     owner = "alphapapa";
     repo = "plz.el";
     rev = "7e456638a651bab3a814e3ea81742dd917509cbb";
-    sha256 = "sha256-8kn9ax1AVF6f9iCTqvVeJZihs03pYAhLjUDooG/ubxY=";
+    hash = "sha256-8kn9ax1AVF6f9iCTqvVeJZihs03pYAhLjUDooG/ubxY=";
   };
 
   postPatch = ''
-    substituteInPlace ./plz.el --replace 'plz-curl-program "curl"' 'plz-curl-program "${curl}/bin/curl"'
+    substituteInPlace ./plz.el \
+      --replace 'plz-curl-program "curl"' 'plz-curl-program "${curl}/bin/curl"'
   '';
 
   meta = {
-    description = "plz is an HTTP library for Emacs";
+    description = "An HTTP library for Emacs";
+    longDescription = ''
+      plz is an HTTP library for Emacs. It uses curl as a backend, which avoids
+      some of the issues with using Emacs’s built-in url library. It supports
+      both synchronous and asynchronous requests. Its API is intended to be
+      simple, natural, and expressive. Its code is intended to be simple and
+      well-organized. Every feature is tested against httpbin.org.
+    '';
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.all;
   };
