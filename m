From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Rename package to httpx-cli
Date: Tue, 03 Oct 2023 16:49:41 +0000
Message-ID: <258830.patch.18c6540075a9@nixpkgs.nixlore.dev>
In-Reply-To: <258830@nixpkgs.nixlore.dev>
References: <258830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258830/commits/18c6540075a91637a9e2cbb99767ca0dc5dd3f3a
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httpx-cli/package.nix | 48 +++++++++++++++++++++++++++
 pkgs/by-name/sv/svchttpx/package.nix  | 48 ---------------------------
 2 files changed, 48 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/ht/httpx-cli/package.nix
 delete mode 100644 pkgs/by-name/sv/svchttpx/package.nix

diff --git a/pkgs/by-name/ht/httpx-cli/package.nix b/pkgs/by-name/ht/httpx-cli/package.nix
new file mode 100644
index 000000000000..cb9cae407b94
--- /dev/null
+++ b/pkgs/by-name/ht/httpx-cli/package.nix
@@ -0,0 +1,48 @@
+{ lib, fetchFromGitHub, graalvm17-ce, maven, fetchurl }:
+let
+  mavenJdk17 = maven.override {
+    jdk = graalvm17-ce;
+  };
+  metadataVersion = "0.3.4";
+in
+mavenJdk17.buildMavenPackage rec {
+  pname = "httpx-cli";
+  version = "v0.43.3";
+
+  metadata = fetchurl {
+    name = "graalvm-reachability-metadata.zip";
+    url = "https://github.com/oracle/graalvm-reachability-metadata/releases/download/${metadataVersion}/graalvm-reachability-metadata-${metadataVersion}.zip";
+    sha256 = "sha256-RJOwL95Mu4oVBt2pKyQjwcMoP3Bv05tVgXNnh92UHA8=";
+  };
+
+  src = fetchFromGitHub {
+    owner = "servicex-sh";
+    repo = "httpx";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-dn0H9IrnlTi3O4qJ+yWZ3cKFdoKWtsUeW5wgg+F5FEs=";
+  };
+
+  preBuild = ''
+    sed -i '/<metadataRepository>/,/<\/metadataRepository>/ s|<version>[0-9]\+\.[0-9]\+\.[0-9]\+</version>|<localPath>${metadata}</localPath>|g' pom.xml
+  '';
+
+  mvnParameters = "-DskipTests -Pnative";
+  mvnHash = "sha256-HGufJSqg9fk2hvCYS+TN7yb2ZeKodSnO9tjvBfjkhSY=";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 target/httpx $out/bin/httpx-cli/httpx-cli
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "httpx is a CLI to execute requests from JetBrains Http File";
+    homepage = "https://github.com/servicex-sh/httpx";
+    license = licenses.apsl20;
+    mainProgram = "httpx-cli";
+    maintainers = with maintainers; [ ghostbuster91 ];
+    inherit (graalvm17-ce.meta) platforms;
+  };
+}
diff --git a/pkgs/by-name/sv/svchttpx/package.nix b/pkgs/by-name/sv/svchttpx/package.nix
deleted file mode 100644
index 9ce2dfdcef1b..000000000000
--- a/pkgs/by-name/sv/svchttpx/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib, fetchFromGitHub, graalvm17-ce, maven, fetchurl }:
-let
-  mavenJdk17 = maven.override {
-    jdk = graalvm17-ce;
-  };
-  metadataVersion = "0.3.4";
-in
-mavenJdk17.buildMavenPackage rec {
-  pname = "svchttpx";
-  version = "v0.43.3";
-
-  metadata = fetchurl {
-    name = "graalvm-reachability-metadata.zip";
-    url = "https://github.com/oracle/graalvm-reachability-metadata/releases/download/${metadataVersion}/graalvm-reachability-metadata-${metadataVersion}.zip";
-    sha256 = "sha256-RJOwL95Mu4oVBt2pKyQjwcMoP3Bv05tVgXNnh92UHA8=";
-  };
-
-  src = fetchFromGitHub {
-    owner = "servicex-sh";
-    repo = "httpx";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-dn0H9IrnlTi3O4qJ+yWZ3cKFdoKWtsUeW5wgg+F5FEs=";
-  };
-
-  preBuild = ''
-    sed -i '/<metadataRepository>/,/<\/metadataRepository>/ s|<version>[0-9]\+\.[0-9]\+\.[0-9]\+</version>|<localPath>${metadata}</localPath>|g' pom.xml
-  '';
-
-  mvnParameters = "-DskipTests -Pnative";
-  mvnHash = "sha256-HGufJSqg9fk2hvCYS+TN7yb2ZeKodSnO9tjvBfjkhSY=";
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm555 target/httpx $out/bin/svchttpx/httpx
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "httpx is a CLI to execute requests from JetBrains Http File";
-    homepage = "https://github.com/servicex-sh/httpx";
-    license = licenses.apsl20;
-    mainProgram = "httpx";
-    maintainers = with maintainers; [ ghostbuster91 ];
-    inherit (graalvm17-ce.meta) platforms;
-  };
-}
