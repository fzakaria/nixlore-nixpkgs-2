From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Add temporary build step
Date: Tue, 08 Feb 2022 07:26:20 +0000
Message-ID: <158560.patch.2b2bf3c12025@nixpkgs.nixlore.dev>
In-Reply-To: <158560@nixpkgs.nixlore.dev>
References: <158560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158560/commits/2b2bf3c12025d767fcda72e1ff2d5e1c5e603f35
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 50501d32e784..70c26eedd4b8 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -258,7 +258,6 @@ let
             # Don't record the configure flags since this causes unnecessary
             # runtime dependencies
             ''
-              set -x
               for i in main/build-defs.h.in scripts/php-config.in; do
                 substituteInPlace $i \
                   --replace '@CONFIGURE_COMMAND@' '(omitted)' \
@@ -282,10 +281,13 @@ let
               fi
             '' + lib.optionalString stdenv.isDarwin ''
               substituteInPlace configure --replace "-lstdc++" "-lc++"
-            '' + ''
-              make test TESTS='--show-diff tests/blacklist.phpt'
             '';
-            # Temporary build step to debug an issue
+
+          checkPhase = ''
+            runHook preCheck
+            make test TESTS='--show-diff'
+            runHook postCheck
+          '';
 
           postInstall = ''
             test -d $out/etc || mkdir $out/etc
