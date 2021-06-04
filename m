From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] calicoctl: init at 3.19.1
Date: Fri, 04 Jun 2021 12:27:43 +0000
Message-ID: <125661.patch.7897c483c960@nixpkgs.nixlore.dev>
In-Reply-To: <125661@nixpkgs.nixlore.dev>
References: <125661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125661/commits/7897c483c960c08b1d4b245900403315bfe04419
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/calico/calicoctl.nix | 48 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  1 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/tools/networking/calico/calicoctl.nix

diff --git a/pkgs/tools/networking/calico/calicoctl.nix b/pkgs/tools/networking/calico/calicoctl.nix
new file mode 100644
index 000000000000..050e2ad1dea2
--- /dev/null
+++ b/pkgs/tools/networking/calico/calicoctl.nix
@@ -0,0 +1,48 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "calicoctl";
+  version = "3.19.1";
+
+  src = fetchFromGitHub {
+    owner = "projectcalico";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-TuuYGDzr9iuMB/dwnCPVLVv/4cUsrhc6T3rhQdJvy3k=";
+  };
+
+  vendorSha256 = "sha256-jcFKdP+Q+SYMTY2c370xWXoNfS58lLD+wd7iJVgjaqc=";
+
+  preBuild = ''
+    buildFlagsArray+=("-ldflags" "-s -w -X github.com/projectcalico/calicoctl/v3/calicoctl/commands.VERSION=v${version}")
+  '';
+
+  excludedPackages = "scripts";
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/calicoctl --help
+    runHook postInstallCheck
+  '';
+
+  # Tests generally seem fine, one is hanging though
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://www.projectcalico.org/";
+    changelog = "https://docs.projectcalico.org/release-notes/";
+    description = " Calico CLI tool";
+    longDescription = ''
+      The command line tool, calicoctl, makes it easy to manage Calico network
+      and security policy, as well as other Calico configurations.
+
+      The calicoctl command line interface provides a number of resource
+      management commands to allow you to create, modify, delete, and view the
+      different Calico resources. This section is a command line reference for
+      calicoctl, organized based on the command hierarchy.
+    '';
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cfda36a9550e..bd295aa0d3c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -225,6 +225,7 @@ in
   buildMaven = callPackage ../build-support/build-maven.nix {};
 
   calico = callPackage ../tools/networking/calico { };
+  calicoctl = callPackage ../tools/networking/calico/calicoctl.nix { };
 
   castget = callPackage ../applications/networking/feedreaders/castget { };
 
