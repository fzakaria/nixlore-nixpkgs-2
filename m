From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] calico: init at 3.19.1
Date: Fri, 04 Jun 2021 12:27:42 +0000
Message-ID: <125661.patch.f9dff3409ae4@nixpkgs.nixlore.dev>
In-Reply-To: <125661@nixpkgs.nixlore.dev>
References: <125661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125661/commits/f9dff3409ae498fa07d703f8e48e05007322839b
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/calico/default.nix | 57 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/tools/networking/calico/default.nix

diff --git a/pkgs/tools/networking/calico/default.nix b/pkgs/tools/networking/calico/default.nix
new file mode 100644
index 000000000000..c98b674c977b
--- /dev/null
+++ b/pkgs/tools/networking/calico/default.nix
@@ -0,0 +1,57 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "calico";
+  version = "3.19.1";
+
+  src = fetchFromGitHub {
+    owner = "projectcalico";
+    repo = "cni-plugin";
+    rev = "v${version}";
+    sha256 = "sha256-k314oe0P49Ki+cI/ejKLflnntyUX0rYMZM6pEaPrMwI=";
+  };
+
+  vendorSha256 = "sha256-DT/P1bcxp6mwdgtooGcnG/4JIBIxeRudwy+tzYTZxsE=";
+
+  preBuild = ''
+    buildFlagsArray+=("-ldflags" "-s -w -X main.VERSION=v${version}")
+  '';
+
+  # calico changes it's behaviour based on it's name, coreutils single binary style.
+  postInstall = ''
+    ln -s $out/bin/calico $out/bin/calico-ipam
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/calico --help
+    $out/bin/calico -v | grep "v${version}"
+    $out/bin/calico-ipam --help
+    $out/bin/calico-ipam -v | grep "v${version}"
+    runHook postInstallCheck
+  '';
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://docs.projectcalico.org/";
+    changelog = "https://docs.projectcalico.org/release-notes/";
+    description = "Cloud native networking and network security";
+    longDescription = ''
+      Calico is an open source networking and network security solution for
+      containers, virtual machines, and native host-based workloads. Calico
+      supports a broad range of platforms including Kubernetes, OpenShift,
+      Docker EE, OpenStack, and bare metal services.
+
+      Whether you opt to use Calico's eBPF data plane or Linux’s standard
+      networking pipeline, Calico delivers blazing fast performance with true
+      cloud-native scalability. Calico provides developers and cluster operators
+      with a consistent experience and set of capabilities whether running in
+      public cloud or on-prem, on a single node, or across a multi-thousand node
+      cluster.
+    '';
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19cbe826b9fd..cfda36a9550e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -224,6 +224,8 @@ in
 
   buildMaven = callPackage ../build-support/build-maven.nix {};
 
+  calico = callPackage ../tools/networking/calico { };
+
   castget = callPackage ../applications/networking/feedreaders/castget { };
 
   castxml = callPackage ../development/tools/castxml {
