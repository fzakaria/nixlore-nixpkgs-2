From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] netbox: build documentation as part of build
Date: Thu, 14 Jul 2022 09:20:37 +0000
Message-ID: <181457.patch.d5eb8cea6163@nixpkgs.nixlore.dev>
In-Reply-To: <181457@nixpkgs.nixlore.dev>
References: <181457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181457/commits/d5eb8cea6163e268dc380ba03dbbf55cff211f1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/netbox/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/netbox/default.nix b/pkgs/servers/web-apps/netbox/default.nix
index 9d60efe94460..788e4c4b0b2a 100644
--- a/pkgs/servers/web-apps/netbox/default.nix
+++ b/pkgs/servers/web-apps/netbox/default.nix
@@ -56,7 +56,6 @@ py.pkgs.buildPythonApplication rec {
       jinja2
       markdown
       markdown-include
-      mkdocs-material
       netaddr
       pillow
       psycopg2
@@ -69,6 +68,22 @@ py.pkgs.buildPythonApplication rec {
       jsonschema
     ] ++ extraBuildInputs;
 
+    buildInputs = with py.pkgs; [
+      mkdocs-material
+      mkdocs-material-extensions
+      mkdocstrings
+      mkdocstrings-python
+    ];
+
+    nativeBuildInputs = [
+      py.pkgs.mkdocs
+    ];
+
+    postBuild = ''
+      PYTHONPATH=$PYTHONPATH:netbox/
+      python -m mkdocs build
+    '';
+
     installPhase = ''
       mkdir -p $out/opt/netbox
       cp -r . $out/opt/netbox
