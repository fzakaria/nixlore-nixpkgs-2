From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] httpx: init at 0.43.3
Date: Tue, 03 Oct 2023 16:49:40 +0000
Message-ID: <258830.patch.28ca3a7c30e6@nixpkgs.nixlore.dev>
In-Reply-To: <258830@nixpkgs.nixlore.dev>
References: <258830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258830/commits/28ca3a7c30e624a62793014e6ac5021b01ea74e7
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svchttpx/package.nix | 48 ++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/sv/svchttpx/package.nix

diff --git a/pkgs/by-name/sv/svchttpx/package.nix b/pkgs/by-name/sv/svchttpx/package.nix
new file mode 100644
index 000000000000..9ce2dfdcef1b
--- /dev/null
+++ b/pkgs/by-name/sv/svchttpx/package.nix
@@ -0,0 +1,48 @@
+{ lib, fetchFromGitHub, graalvm17-ce, maven, fetchurl }:
+let
+  mavenJdk17 = maven.override {
+    jdk = graalvm17-ce;
+  };
+  metadataVersion = "0.3.4";
+in
+mavenJdk17.buildMavenPackage rec {
+  pname = "svchttpx";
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
+    install -Dm555 target/httpx $out/bin/svchttpx/httpx
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "httpx is a CLI to execute requests from JetBrains Http File";
+    homepage = "https://github.com/servicex-sh/httpx";
+    license = licenses.apsl20;
+    mainProgram = "httpx";
+    maintainers = with maintainers; [ ghostbuster91 ];
+    inherit (graalvm17-ce.meta) platforms;
+  };
+}
