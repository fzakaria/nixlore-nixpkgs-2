From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] changedetection-io: fix html extraction always returning no content
Date: Sat, 22 Oct 2022 00:36:43 +0000
Message-ID: <197144.patch.544524895f3a@nixpkgs.nixlore.dev>
In-Reply-To: <197144@nixpkgs.nixlore.dev>
References: <197144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197144/commits/544524895f3ad54632fb838702cd85fd38b97562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/changedetection-io/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/servers/web-apps/changedetection-io/default.nix b/pkgs/servers/web-apps/changedetection-io/default.nix
index c86357637e48..3ccc41859853 100644
--- a/pkgs/servers/web-apps/changedetection-io/default.nix
+++ b/pkgs/servers/web-apps/changedetection-io/default.nix
@@ -1,5 +1,6 @@
 { lib
 , fetchFromGitHub
+, fetchurl
 , python3
 }:
 let
@@ -18,6 +19,17 @@ let
           "test_redirect"
         ];
       });
+      lxml = prev.lxml.override {
+        libxml2 = prev.libxml2.overrideAttrs (old: rec {
+          # etree.fromstring always returns None with 2.10.0
+          version = "2.9.14";
+
+          src = fetchurl {
+            url = "mirror://gnome/sources/libxml2/${lib.versions.majorMinor version}/libxml2-${version}.tar.xz";
+            sha256 = "sha256-YNdKJX0czsBHXnScui8hVZ5IE577pv8oIkNXx8eY3+4=";
+          };
+        });
+      };
       werkzeug = prev.werkzeug.overridePythonAttrs (old: rec {
         version = "2.0.3";
         src = old.src.override {
