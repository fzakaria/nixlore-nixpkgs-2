From: "Julien Debon" <julien.debon@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liquibase: fix Main -> LiquibaseCommandLine
Date: Mon, 04 Apr 2022 15:48:44 +0000
Message-ID: <167198.patch.c6e3ceddd02d@nixpkgs.nixlore.dev>
In-Reply-To: <167198@nixpkgs.nixlore.dev>
References: <167198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167198/commits/c6e3ceddd02dfa632b625430d516eca8efe9fb76
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main Java class for Liquibase has changed from `Main` to
`LiquibaseCommandLine` in recent Liquibase versions.

Closes https://github.com/NixOS/nixpkgs/issues/166208
---
 pkgs/development/tools/database/liquibase/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/database/liquibase/default.nix b/pkgs/development/tools/database/liquibase/default.nix
index 06f4c947b205..e1c6f0a8131a 100644
--- a/pkgs/development/tools/database/liquibase/default.nix
+++ b/pkgs/development/tools/database/liquibase/default.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
       ${lib.concatStringsSep "\n" (map (p: addJars "${p}/share/java") extraJars)}
 
       ${lib.getBin jre}/bin/java -cp "\$CP" \$JAVA_OPTS \
-        liquibase.integration.commandline.Main \''${1+"\$@"}
+        liquibase.integration.commandline.LiquibaseCommandLine \''${1+"\$@"}
       EOF
       chmod +x $out/bin/liquibase
   '';
