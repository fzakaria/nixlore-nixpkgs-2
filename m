From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtwebengine: apply userscript mgmt patch
Date: Sun, 30 Apr 2023 18:53:49 +0000
Message-ID: <229160.patch.ed8e5060bfa3@nixpkgs.nixlore.dev>
In-Reply-To: <229160@nixpkgs.nixlore.dev>
References: <229160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229160/commits/ed8e5060bfa3456bb0d18c1f9173c3d247750bef
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit can be reverted when we bump qt to 6.5.1.
---
 pkgs/development/libraries/qt-6/modules/qtwebengine.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
index fadbc5d2bfa3..9087f1a11655 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
@@ -6,6 +6,7 @@
 , buildPackages
 , bison
 , coreutils
+, fetchpatch
 , flex
 , git
 , gperf
@@ -135,6 +136,12 @@ qtModule {
     # environment variable, since NixOS relies on it working.
     # See https://github.com/NixOS/nixpkgs/issues/226484 for more context.
     ../patches/qtwebengine-xkb-includes.patch
+    # FIXME: remove after 6.5.1 bump; fixes broken hinting in qutebrowser
+    (fetchpatch {
+      url = "https://codereview.qt-project.org/changes/qt%2Fqtwebengine~474114/revisions/4/patch?download";
+      sha256 = "sha256-ral8KJBQD1NCd4MWX4768SQ+AE+iEhyuzTfRMX0+0dw=";
+      decode = "base64 -d";
+    })
   ];
 
   postPatch = ''
