From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] php: fix generating files
Date: Mon, 01 Jun 2020 21:25:38 +0000
Message-ID: <89329.patch.8cd506b5b160@nixpkgs.nixlore.dev>
In-Reply-To: <89329@nixpkgs.nixlore.dev>
References: <89329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89329/commits/8cd506b5b1602cfbeabe5d1a1183bc6ce4caeaa6
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 4e90cf92f2fc..e2fa4224fa1e 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -238,12 +238,15 @@ let
               substituteInPlace $i \
                 --replace 'test -x "$PKG_CONFIG"' 'type -P "$PKG_CONFIG" >/dev/null'
             done
-          '' + ''
+          ''
+          # A wrapper around Autoconf that generates files to build PHP on *nix systems
+          + lib.optionalString (lib.versionOlder version "7.4") ''
             ./buildconf --copy --force
-
-            if test -f $src/genfiles; then
-              ./genfiles
-            fi
+            ./genfiles
+          ''
+          + lib.optionalString (lib.versionAtLeast version "7.4") ''
+            ./buildconf --force
+            ./scripts/dev/genfiles
           '';
 
           preInstall = lib.optionalString pearSupport ''
