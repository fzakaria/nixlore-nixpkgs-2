From: =?utf-8?q?=D0=94=D0=B0=D0=BC=D1=98=D0=B0=D0=BD_=D0=93=D0=B5=D0=BE=D1=80?= =?utf-8?q?=D0=B3=D0=B8=D0=B5=D0=B2=D1=81=D0=BA=D0=B8?= <gdamjan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] uwsgi: the php 8.x library is just libphp.so, not libphp8
Date: Sun, 26 Dec 2021 11:23:44 +0000
Message-ID: <152214.patch.1932f6f6e80d@nixpkgs.nixlore.dev>
In-Reply-To: <152214@nixpkgs.nixlore.dev>
References: <152214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152214/commits/1932f6f6e80d67c3349e221ffb7f2a6a96189ebd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patch taken from the archlinux PKGBUILD
https://github.com/archlinux/svntogit-community/blob/dc8835dbc3f1735f5eb0ccdcd877d60446cccec2/trunk/PKGBUILD#L106

(cherry picked from commit f403517f58c4f3da1dab43724b80fb410e81d567)
---
 pkgs/servers/uwsgi/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
index 42a2671b1ab7..03730adc4c59 100644
--- a/pkgs/servers/uwsgi/default.nix
+++ b/pkgs/servers/uwsgi/default.nix
@@ -91,12 +91,15 @@ stdenv.mkDerivation rec {
     inherit python2 python3;
   };
 
+  php8 = builtins.head (builtins.splitVersion php.version) == "8";
+  php8_no_version = ''sed -e "s/ + php_version//" -i plugins/php/uwsgiplugin.py'';
+
   postPatch = ''
     for f in uwsgiconfig.py plugins/*/uwsgiplugin.py; do
       substituteInPlace "$f" \
         --replace pkg-config "$PKG_CONFIG"
     done
-  '';
+  '' + (lib.optionalString php8 php8_no_version);
 
   configurePhase = ''
     export pluginDir=$out/lib/uwsgi
