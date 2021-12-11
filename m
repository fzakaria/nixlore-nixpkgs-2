From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] emacs.pkgs.tsc: 0.16.1 -> 0.18.0
Date: Sat, 11 Dec 2021 12:56:41 +0000
Message-ID: <150239.patch.00af59359fd4@nixpkgs.nixlore.dev>
In-Reply-To: <150239@nixpkgs.nixlore.dev>
References: <150239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150239/commits/00af59359fd4ce22922b438527ebe71fefea586e
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use auto-updater JSON
---
 .../editors/emacs/elisp-packages/tsc/default.nix    | 13 +++++--------
 .../editors/emacs/elisp-packages/tsc/src.json       | 10 ++++++++++
 2 files changed, 15 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/tsc/src.json

diff --git a/pkgs/applications/editors/emacs/elisp-packages/tsc/default.nix b/pkgs/applications/editors/emacs/elisp-packages/tsc/default.nix
index ae0c5c28736c..a9462298979d 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/tsc/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/tsc/default.nix
@@ -15,14 +15,11 @@
 }:
 
 let
-  version = "0.16.1";
 
-  src = fetchFromGitHub {
-    owner = "emacs-tree-sitter";
-    repo = "elisp-tree-sitter";
-    rev = version;
-    sha256 = "sha256-tAohHdAsy/HTFFPSNOo0UyrdolH8h0KF2ekFXuLltBE=";
-  };
+  srcMeta = lib.importJSON ./src.json;
+  inherit (srcMeta) version;
+
+  src = fetchFromGitHub srcMeta.src;
 
   tsc = melpaBuild {
     inherit src;
@@ -62,7 +59,7 @@ let
       rm -r $out/lib
     '';
 
-    cargoSha256 = "sha256-7UOhs3wx6fGvqPjNxUKoEHwPtiJ5zgLFPwDSvhYlmis=";
+    inherit (srcMeta) cargoSha256;
   };
 
 in symlinkJoin {
diff --git a/pkgs/applications/editors/emacs/elisp-packages/tsc/src.json b/pkgs/applications/editors/emacs/elisp-packages/tsc/src.json
new file mode 100644
index 000000000000..6aa6fee1830a
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/tsc/src.json
@@ -0,0 +1,10 @@
+{
+  "src": {
+    "owner": "emacs-tree-sitter",
+    "repo": "elisp-tree-sitter",
+    "rev": "909717c685ff5a2327fa2ca8fb8a25216129361c",
+    "sha256": "LrakDpP3ZhRQqz47dPcyoQnu5lROdaNlxGaQfQT6u+k="
+  },
+  "version": "0.18.0",
+  "cargoSha256": "sha256-IRCZqszBkGF8anF/kpcPOzHdOP4lAtJBAp6FS5tAOx8="
+}
