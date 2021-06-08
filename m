From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-cola: fix usage of git-cola-sequence-editor
Date: Tue, 08 Jun 2021 07:41:44 +0000
Message-ID: <126170.patch.9e95acfaf6d2@nixpkgs.nixlore.dev>
In-Reply-To: <126170@nixpkgs.nixlore.dev>
References: <126170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126170/commits/9e95acfaf6d29429f08a6e8aaa2855f725aa82d8
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-and-tools/git-cola/default.nix                 | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git-cola/default.nix b/pkgs/applications/version-management/git-and-tools/git-cola/default.nix
index 707e0855d151..9938d8ad80ee 100644
--- a/pkgs/applications/version-management/git-and-tools/git-cola/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git-cola/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, python3Packages, gettext, git, qt5 }:
+{ lib, fetchFromGitHub, fetchpatch, python3Packages, gettext, git, qt5 }:
 
 let
   inherit (python3Packages) buildPythonApplication pyqt5 sip_4 pyinotify;
@@ -14,6 +14,14 @@ in buildPythonApplication rec {
     sha256 = "11186pdgaw5p4iv10dqcnynf5pws2v9nhqqqca7z5b7m20fpfjl7";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/git-cola/git-cola/commit/bdd6121f795186bbed9335995ef77a47ed007092.patch";
+      sha256 = "sha256-mTOGWatIcKB8+DBh5wu1GfcP1LZDiQjhAshlVgguKdk=";
+      name = "bdd6121f795186bbed9335995ef77a47ed007092.patch";
+    })
+  ];
+
   buildInputs = [ git gettext ];
   propagatedBuildInputs = [ pyqt5 sip_4 pyinotify ];
   nativeBuildInputs = [ qt5.wrapQtAppsHook ];
