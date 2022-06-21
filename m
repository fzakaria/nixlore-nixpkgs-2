From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] woodpecker-{agent,cli,server}: init at 0.15.3
Date: Tue, 21 Jun 2022 12:59:30 +0000
Message-ID: <178441.patch.9961436d54da@nixpkgs.nixlore.dev>
In-Reply-To: <178441@nixpkgs.nixlore.dev>
References: <178441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178441/commits/9961436d54da0fee24838c28b50592a9b7dd6135
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../woodpecker/agent.nix                      | 29 +++++++++
 .../continuous-integration/woodpecker/cli.nix | 29 +++++++++
 .../woodpecker/common.nix                     | 17 ++++++
 .../woodpecker/server.nix                     | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++
 5 files changed, 140 insertions(+)
 create mode 100644 pkgs/development/tools/continuous-integration/woodpecker/agent.nix
 create mode 100644 pkgs/development/tools/continuous-integration/woodpecker/cli.nix
 create mode 100644 pkgs/development/tools/continuous-integration/woodpecker/common.nix
 create mode 100644 pkgs/development/tools/continuous-integration/woodpecker/server.nix

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/agent.nix b/pkgs/development/tools/continuous-integration/woodpecker/agent.nix
new file mode 100644
index 000000000000..cf2b4e6ee369
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/woodpecker/agent.nix
@@ -0,0 +1,29 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+let
+  inherit (import ./common.nix { inherit lib fetchFromGitHub; })
+    meta
+    version
+    src
+    ;
+in
+buildGoModule {
+  pname = "woodpecker-agent";
+  inherit version src;
+  vendorSha256 = null;
+
+  subPackages = "cmd/agent";
+
+  CGO_ENABLED = false;
+
+  ldflags = [
+    "-s"
+    "-w"
+    ''-extldflags "-static"''
+    "-X github.com/woodpecker-ci/woodpecker/version.Version=${version}"
+  ];
+
+  meta = meta // {
+    description = "Woodpecker Continuous Integration agent";
+    mainProgram = "agent";
+  };
+}
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/cli.nix b/pkgs/development/tools/continuous-integration/woodpecker/cli.nix
new file mode 100644
index 000000000000..ba9792e31cbf
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/woodpecker/cli.nix
@@ -0,0 +1,29 @@
+{ lib, buildGoModule, fetchFromGitHub, mkYarnPackage }:
+let
+  inherit (import ./common.nix { inherit lib fetchFromGitHub; })
+    meta
+    version
+    src
+    ;
+in
+buildGoModule {
+  pname = "woodpecker-cli";
+  inherit version src;
+  vendorSha256 = null;
+
+  subPackages = "cmd/cli";
+
+  CGO_ENABLED = false;
+
+  ldflags = [
+    "-s"
+    "-w"
+    ''-extldflags "-static"''
+    "-X github.com/woodpecker-ci/woodpecker/version.Version=${version}"
+  ];
+
+  meta = meta // {
+    description = "Command line client for the Woodpecker Continuous Integration server";
+    mainProgram = "cli";
+  };
+}
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
new file mode 100644
index 000000000000..ffcbe6479853
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
@@ -0,0 +1,17 @@
+{ lib, fetchFromGitHub }:
+rec {
+  version = "0.15.3";
+
+  src = fetchFromGitHub {
+    owner = "woodpecker-ci";
+    repo = "woodpecker";
+    rev = "v${version}";
+    sha256 = "sha256-HOOH3H2SXLcT2oW/xL80TO+ZSI+Haulnznpb4hlCQow=";
+  };
+
+  meta = with lib; {
+    homepage = "https://woodpecker-ci.org/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ambroisie ];
+  };
+}
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/server.nix b/pkgs/development/tools/continuous-integration/woodpecker/server.nix
new file mode 100644
index 000000000000..e77dbada9cfa
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/woodpecker/server.nix
@@ -0,0 +1,59 @@
+{ lib, buildGoModule, fetchFromGitHub, mkYarnPackage, glibc }:
+let
+  inherit (import ./common.nix { inherit lib fetchFromGitHub; })
+    meta
+    version
+    src
+    ;
+
+  frontend = mkYarnPackage {
+    pname = "woodpecker-frontend";
+    inherit version;
+
+    src = "${src}/web";
+
+    packageJSON = "${src}/web/package.json";
+    yarnLock = "${src}/web/yarn.lock";
+
+    buildPhase = ''
+      yarn build
+    '';
+
+    distPhase = "true";
+  };
+in
+buildGoModule {
+  pname = "woodpecker-server";
+  inherit version src;
+  vendorSha256 = null;
+
+  subPackages = "cmd/server";
+
+  buildInputs = [
+    glibc.static
+  ];
+
+  CGO_ENABLED = true;
+
+  # FIXME: what about stdenv.hostPlatform.isMusl
+  cflags = [
+    "-I${lib.getDev glibc}/include"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    ''-extldflags "-static"''
+    "-X github.com/woodpecker-ci/woodpecker/version.Version=${version}"
+    "-L ${lib.getLib glibc}/lib"
+  ];
+
+  postPatch = ''
+    cp -r ${frontend}/libexec/woodpecker-ci/deps/woodpecker-ci/dist web/dist
+  '';
+
+  meta = meta // {
+    description = "Woodpecker Continuous Integration server";
+    mainProgram = "server";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e53048ee6ad2..9d5dafcfef93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11491,6 +11491,12 @@ with pkgs;
 
   woff2 = callPackage ../development/web/woff2 { };
 
+  woodpecker-agent = callPackage ../development/tools/continuous-integration/woodpecker/agent.nix { };
+
+  woodpecker-cli = callPackage ../development/tools/continuous-integration/woodpecker/cli.nix { };
+
+  woodpecker-server = callPackage ../development/tools/continuous-integration/woodpecker/server.nix { };
+
   woof = callPackage ../tools/misc/woof { };
 
   wootility = callPackage ../tools/misc/wootility {
