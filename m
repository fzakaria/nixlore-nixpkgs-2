From: "Shikanime Deva" <shikanime.deva@shikanime.studio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] crc: init at 2.3.0
Date: Sat, 25 Jun 2022 17:55:49 +0000
Message-ID: <179048.patch.44df96545e4a@nixpkgs.nixlore.dev>
In-Reply-To: <179048@nixpkgs.nixlore.dev>
References: <179048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179048/commits/44df96545e4ae3d45563627380d5e0bfbcd3ee9b
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/crc/default.nix        | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/crc/default.nix

diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
new file mode 100644
index 000000000000..82e69c0a419e
--- /dev/null
+++ b/pkgs/applications/networking/cluster/crc/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, testers
+, crc
+}:
+
+buildGoModule rec {
+  pname = "crc";
+  version = "2.3.0";
+  gitCommit = "502bf1d";
+
+  src = fetchFromGitHub {
+    owner = "code-ready";
+    repo = "crc";
+    rev = "v${version}";
+    sha256 = "HDIzCMwzqJj/L2wJf10MWRX9u4TbW+EjzBp2LtUqBLg=";
+  };
+
+  vendorSha256 = null;
+
+  buildPhase = ''
+    make SHELL=$SHELL COMMIT_SHA=${gitCommit}
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = crc;
+    command = "crc version";
+    version = "v${version}";
+  };
+
+  meta = with lib; {
+    description = "Manages a local OpenShift 4.x cluster or a Podman VM optimized for testing and development purposes";
+    homepage = "https://crc.dev";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ shikanime ];
+    mainProgram = "crc";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da373b207d7a..4888be7b8f57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -366,6 +366,8 @@ with pkgs;
 
   containerpilot = callPackage ../applications/networking/cluster/containerpilot { };
 
+  crc = callPackage ../applications/networking/cluster/crc { };
+
   coordgenlibs  = callPackage ../development/libraries/coordgenlibs { };
 
   cp437 = callPackage ../tools/misc/cp437 { };
