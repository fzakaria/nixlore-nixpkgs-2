From: "Peter Stewart" <poita66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auth0-cli: init at 0.11.7
Date: Tue, 03 May 2022 04:34:48 +0000
Message-ID: <171352.patch.903a09051e7c@nixpkgs.nixlore.dev>
In-Reply-To: <171352@nixpkgs.nixlore.dev>
References: <171352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171352/commits/903a09051e7c51d88cdc2ffb46ddbf01b2f72b8f
X-GitHub-Login: poita66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/auth0-cli/default.nix | 55 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  1 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/applications/misc/auth0-cli/default.nix

diff --git a/pkgs/applications/misc/auth0-cli/default.nix b/pkgs/applications/misc/auth0-cli/default.nix
new file mode 100644
index 000000000000..3936072148c8
--- /dev/null
+++ b/pkgs/applications/misc/auth0-cli/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, runCommand
+, testers
+, auth0-cli
+}:
+
+buildGoModule rec {
+  pname = "auth0-cli";
+  version = "0.11.7";
+
+  src = fetchFromGitHub {
+    owner = "auth0";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "15vjqhrrbcg1za3vrshygan1kmp0d14xnffhfr0kix27nz6z442d";
+  };
+
+  vendorSha256 = "0r20snd45cq4lwzq8kxqmnbd6s0aqfd4sblijfrpc2a2189shp8s";
+
+  preBuild = ''
+      substituteInPlace ./Makefile \
+        --replace "\$(shell git describe --abbrev=0)" "v${version}" \
+        --replace "\$(shell git rev-parse --short HEAD)" "v${version}" \
+        --replace "\$(shell git rev-parse --verify --abbrev-ref HEAD)" "v${version}" \
+        --replace "\$(shell git status --porcelain --untracked-files=no)" ""
+    '';
+
+  buildPhase = ''
+      runHook preBuild
+
+      make build
+
+      runHook postBuild
+    '';
+
+  checkPhase = ''
+      make test
+    '';
+
+  passthru.tests.version = testers.testVersion {
+    package = auth0-cli;
+    command = "auth0 --version";
+    version = "v${version}";
+  };
+
+  meta = with lib; {
+    description = "Supercharge your developer workflow. 🚀";
+    homepage = "https://github.com/auth0/auth0-cli";
+    license = licenses.mit;
+    maintainers = with maintainers; [ "poita66" ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5aca0f5950a7..e716b8842a30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -236,6 +236,7 @@ with pkgs;
 
   appthreat-depscan = callPackage ../development/tools/appthreat-depscan { };
 
+  auth0-cli = callPackage ../applications/misc/auth0-cli { };
 
   authy = callPackage ../applications/misc/authy { };
 
