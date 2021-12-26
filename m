From: =?utf-8?q?=D0=94=D0=B0=D0=BC=D1=98=D0=B0=D0=BD_=D0=93=D0=B5=D0=BE=D1=80?= =?utf-8?q?=D0=B3=D0=B8=D0=B5=D0=B2=D1=81=D0=BA=D0=B8?= <gdamjan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] uwsgi: non-weird postPatch :)
Date: Sun, 26 Dec 2021 11:23:46 +0000
Message-ID: <152214.patch.570e3c83f2e4@nixpkgs.nixlore.dev>
In-Reply-To: <152214@nixpkgs.nixlore.dev>
References: <152214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152214/commits/570e3c83f2e4419a510f327f5bf4e8c851a9e917
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fffd75e23c02e1571a78f58e8b7a377f0ee50944)
---
 pkgs/servers/uwsgi/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
index 86aff79f2486..e8bfed1ab89b 100644
--- a/pkgs/servers/uwsgi/default.nix
+++ b/pkgs/servers/uwsgi/default.nix
@@ -92,15 +92,15 @@ stdenv.mkDerivation rec {
     inherit python2 python3;
   };
 
-  php8 = builtins.head (builtins.splitVersion php.version) == "8";
-  php8_no_version = ''sed -e "s/ + php_version//" -i plugins/php/uwsgiplugin.py'';
-
   postPatch = ''
     for f in uwsgiconfig.py plugins/*/uwsgiplugin.py; do
       substituteInPlace "$f" \
         --replace pkg-config "$PKG_CONFIG"
     done
-  '' + (lib.optionalString php8 php8_no_version);
+    ${lib.optionalString (lib.versionAtLeast php.version "8") ''
+        sed -e "s/ + php_version//" -i plugins/php/uwsgiplugin.py
+    ''}
+  '';
 
   configurePhase = ''
     export pluginDir=$out/lib/uwsgi
