From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] crc: init at 2.4.1
Date: Sat, 25 Jun 2022 17:55:48 +0000
Message-ID: <179048.patch.c6f8367b1e7b@nixpkgs.nixlore.dev>
In-Reply-To: <179048@nixpkgs.nixlore.dev>
References: <179048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179048/commits/c6f8367b1e7be9b4a2b9525b873e569b53fc4758
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/crc/default.nix        | 56 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/crc/default.nix

diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
new file mode 100644
index 000000000000..66485a025d6a
--- /dev/null
+++ b/pkgs/applications/networking/cluster/crc/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, git
+, stdenv
+, testers
+, crc
+}:
+
+buildGoModule rec {
+  pname = "crc";
+  version = "2.4.1";
+
+  src = fetchFromGitHub {
+    owner = "code-ready";
+    repo = "crc";
+    rev = "v${version}";
+    sha256 = "sha256-4ckHvIswVwECAKsa/yN9rJSqZb04ZP1Zomq+1UdT1OY=";
+    # makefile calculates git commit and needs the git folder for it
+    leaveDotGit = true;
+  };
+
+  vendorSha256 = null;
+
+  nativeBuildInputs = [ git ];
+
+  buildPhase = ''
+    export HOME=$(mktemp -d)
+    runHook preBuild
+    make
+    runHook postBuild
+  '';
+
+  # tests are currently broken on aarch64-darwin
+  # https://github.com/code-ready/crc/issues/3237
+  doCheck = !(stdenv.isDarwin && stdenv.isAarch64);
+
+  checkPhase = ''
+    runHook preCheck
+    make test
+    runHook postCheck
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = crc;
+    command = "HOME=$(mktemp -d) crc version";
+  };
+
+  meta = with lib; {
+    description = "Manages a local OpenShift 4.x cluster or a Podman VM optimized for testing and development purposes";
+    homepage = "https://crc.dev";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shikanime tricktron ];
+    mainProgram = "crc";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index daa41e5e4db1..210052c6f56b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -366,6 +366,8 @@ with pkgs;
 
   containerpilot = callPackage ../applications/networking/cluster/containerpilot { };
 
+  crc = callPackage ../applications/networking/cluster/crc { };
+
   coordgenlibs  = callPackage ../development/libraries/coordgenlibs { };
 
   cp437 = callPackage ../tools/misc/cp437 { };
