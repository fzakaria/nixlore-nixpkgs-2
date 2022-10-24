From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] changedetection-io: remove no longer required override
Date: Mon, 24 Oct 2022 00:07:12 +0000
Message-ID: <197459.patch.feb4be1b9789@nixpkgs.nixlore.dev>
In-Reply-To: <197459@nixpkgs.nixlore.dev>
References: <197459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197459/commits/feb4be1b9789cf5d5ab90c2267972ab9a7cffc9a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/changedetection-io/default.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/servers/web-apps/changedetection-io/default.nix b/pkgs/servers/web-apps/changedetection-io/default.nix
index 495da0192706..cd53cf147445 100644
--- a/pkgs/servers/web-apps/changedetection-io/default.nix
+++ b/pkgs/servers/web-apps/changedetection-io/default.nix
@@ -19,17 +19,6 @@ let
           "test_redirect"
         ];
       });
-      lxml = prev.lxml.override {
-        libxml2 = prev.libxml2.overrideAttrs (old: rec {
-          # etree.fromstring always returns None with 2.10.0
-          version = "2.9.14";
-
-          src = fetchurl {
-            url = "mirror://gnome/sources/libxml2/${lib.versions.majorMinor version}/libxml2-${version}.tar.xz";
-            sha256 = "sha256-YNdKJX0czsBHXnScui8hVZ5IE577pv8oIkNXx8eY3+4=";
-          };
-        });
-      };
       werkzeug = prev.werkzeug.overridePythonAttrs (old: rec {
         version = "2.0.3";
         src = old.src.override {
