From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] variety: add app indicator support
Date: Mon, 12 Sep 2022 06:40:18 +0000
Message-ID: <190884.patch.7073dcc0903f@nixpkgs.nixlore.dev>
In-Reply-To: <190884@nixpkgs.nixlore.dev>
References: <190884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190884/commits/7073dcc0903f41b7ea23c2d407a9f9b22c13a5df
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/variety/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/variety/default.nix b/pkgs/applications/misc/variety/default.nix
index 10b98e0642c0..83c3fb69d19c 100644
--- a/pkgs/applications/misc/variety/default.nix
+++ b/pkgs/applications/misc/variety/default.nix
@@ -15,6 +15,8 @@
 , feh
 , imagemagickSupport ? true
 , imagemagick
+, appindicatorSupport ? true
+, libayatana-appindicator-gtk3
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -41,7 +43,8 @@ python3.pkgs.buildPythonApplication rec {
     hicolor-icon-theme
     libnotify
     librsvg
-  ];
+  ]
+  ++ lib.optional appindicatorSupport libayatana-appindicator-gtk3;
 
   propagatedBuildInputs = with python3.pkgs; [
     beautifulsoup4
