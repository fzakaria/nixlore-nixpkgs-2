From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Add temporary build step
Date: Tue, 08 Feb 2022 07:26:18 +0000
Message-ID: <158560.patch.e79f0b71113d@nixpkgs.nixlore.dev>
In-Reply-To: <158560@nixpkgs.nixlore.dev>
References: <158560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158560/commits/e79f0b71113d059785bf9705b208ec82906a6a7e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 34cdd2ad202a..0494b8e77165 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -281,7 +281,10 @@ let
               fi
             '' + lib.optionalString stdenv.isDarwin ''
               substituteInPlace configure --replace "-lstdc++" "-lc++"
+            '' + ''
+              make test TESTS='--show-diff tests/blacklist.phpt'
             '';
+            # Temporary build step to debug an issue
 
           postInstall = ''
             test -d $out/etc || mkdir $out/etc
@@ -320,11 +323,6 @@ let
             inherit ztsSupport;
           };
 
-          # Temporary build step to debug an issue
-          checkPhase = ''
-            make test TESTS='--show-diff tests/blacklist.phpt'
-          '';
-
           meta = with lib; {
             description = "An HTML-embedded scripting language";
             homepage = "https://www.php.net/";
