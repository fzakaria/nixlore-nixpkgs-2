From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lemminx: fake git properties file
Date: Wed, 20 Sep 2023 05:33:26 +0000
Message-ID: <256243.patch.440750233acd@nixpkgs.nixlore.dev>
In-Reply-To: <256243@nixpkgs.nixlore.dev>
References: <256243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256243/commits/440750233acdd3416dc7b32c335eff679178ef2b
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lemminx reads the version and git commit at runtime from a
git.properties file. As a result, we need to fake it.
---
 .../language-servers/lemminx/default.nix      | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/language-servers/lemminx/default.nix b/pkgs/development/tools/language-servers/lemminx/default.nix
index ed39131d5105..fcd9f701c858 100644
--- a/pkgs/development/tools/language-servers/lemminx/default.nix
+++ b/pkgs/development/tools/language-servers/lemminx/default.nix
@@ -10,24 +10,32 @@ maven.buildMavenPackage rec {
     owner = "eclipse";
     repo = "lemminx";
     rev = version;
-
     hash = "sha256-8pHTfncM7N+IGB6NHQOZBqBKs6xKol9pvLDAbKTpPw4=";
   };
 
-  mvnHash = "sha256-PVWqqdNiKc6anYYF8v5PaB/HfIcJI/3FFqxS4AERWXg=";
+  prePatch = ''
+  cat > ./org.eclipse.lemminx/src/main/resources/git.properties << EOF
+  git.build.version=${version}-
+  git.commit.id.abbrev=abcdefg
+  git.commit.message.short=Latest
+  git.branch=main
+  EOF
+  '';
+
+  mvnHash = "sha256-sIiCp1AorVQXt13Tq0vw9jGioG3zcQMqqKS/Q0Tf4MQ=";
 
   buildOffline = true;
   mvnDepsParameters = "-Dmaven.gitcommitid.skip=true";
-  mvnParameters = "-Dmaven.gitcommitid.skip=true -DskipTests";
+  mvnParameters = "-Dmaven.gitcommitid.skip=true -Dtest='!XMLValidationCommandTest, !XMLValidationExternalResourcesBasedOnDTDTest, !XMLSchemaPublishDiagnosticsTest'";
 
   # not needed for lemminx because we will disable tests as they are depending
   # on the .git folder which makes the package not deterministic. Just here
   # to showcase the usage.
 
-  #manualMvnArtifacts = [
-  #  "org.apache.maven.surefire:surefire-junit-platform:3.1.2"
-  #  "org.junit.platfo:rm:junit-platform-launcher:1.9.3"
-  #];
+  manualMvnArtifacts = [
+    "org.apache.maven.surefire:surefire-junit-platform:3.1.2"
+    "org.junit.platform:junit-platform-launcher:1.10.0"
+  ];
 
   installPhase = ''
     runHook preInstall
