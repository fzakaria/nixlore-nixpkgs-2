From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass: set mainProgram and pass-with-extentions's name to pass
Date: Thu, 08 Sep 2022 07:18:29 +0000
Message-ID: <190269.patch.25c9b1ce42c3@nixpkgs.nixlore.dev>
In-Reply-To: <190269@nixpkgs.nixlore.dev>
References: <190269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190269/commits/25c9b1ce42c338fad482f6df9d377f3c5b1075a1
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can use lib.getExe to get the executable name now.
---
 pkgs/tools/security/pass/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
index f8692edead29..afb6d2e0dc31 100644
--- a/pkgs/tools/security/pass/default.nix
+++ b/pkgs/tools/security/pass/default.nix
@@ -31,7 +31,8 @@ let
       selected = [ pass ] ++ extensions passExtensions
         ++ lib.optional tombPluginSupport passExtensions.tomb;
     in buildEnv {
-      name = "pass-extensions-env";
+      # lib.getExe looks for name, so we keep it the same as mainProgram
+      name = "pass";
       paths = selected;
       nativeBuildInputs = [ makeWrapper ];
       buildInputs = concatMap (x: x.buildInputs) selected;
@@ -156,6 +157,7 @@ stdenv.mkDerivation rec {
     description = "Stores, retrieves, generates, and synchronizes passwords securely";
     homepage    = "https://www.passwordstore.org/";
     license     = licenses.gpl2Plus;
+    mainProgram = "pass";
     maintainers = with maintainers; [ lovek323 fpletz tadfisher globin ma27 ];
     platforms   = platforms.unix;
 
