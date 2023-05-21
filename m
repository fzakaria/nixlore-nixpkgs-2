From: =?utf-8?q?David_S=C3=A1nchez?= <davidslt+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] infrastructure-agent: init at 1.53.0
Date: Sun, 21 May 2023 00:11:10 +0000
Message-ID: <233115.patch.01da64541146@nixpkgs.nixlore.dev>
In-Reply-To: <233115@nixpkgs.nixlore.dev>
References: <233115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233115/commits/01da64541146167f7b3f00f72acd02ba5693373b
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../infrastructure-agent/default.nix          | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/servers/monitoring/infrastructure-agent/default.nix

diff --git a/pkgs/servers/monitoring/infrastructure-agent/default.nix b/pkgs/servers/monitoring/infrastructure-agent/default.nix
new file mode 100644
index 000000000000..8824c5825597
--- /dev/null
+++ b/pkgs/servers/monitoring/infrastructure-agent/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "infrastructure-agent";
+  version = "1.53.0";
+
+  src = fetchFromGitHub {
+    owner = "newrelic";
+    repo = "infrastructure-agent";
+    rev = version;
+    hash = "sha256-N6WxuBwUpF0M5drif1SKNFyd6cSPa8ldKuWA6aNYATE=";
+  };
+
+  vendorHash = "sha256-dYpja3HWjnczV0CsaN7LBnT4oAnmtBY4h+cnHXWaoG4=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.buildVersion=${version}"
+    "-X main.gitCommit=${src.rev}"
+  ];
+
+  CGO_ENABLED =
+    if stdenv.isDarwin
+    then "1"
+    else "0";
+
+  subPackages = [
+    "cmd/newrelic-infra"
+    "cmd/newrelic-infra-ctl"
+    "cmd/newrelic-infra-service"
+  ];
+
+  meta = with lib; {
+    description = "New Relic Infrastructure Agent";
+    homepage = "https://github.com/newrelic/infrastructure-agent.git";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ DavSanchez ];
+    mainProgram = "newrelic-infra";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d63363da0ea..98488c8818bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31778,6 +31778,8 @@ with pkgs;
 
   inframap = callPackage ../applications/networking/cluster/inframap { };
 
+  infrastructure-agent = callPackages ../servers/monitoring/infrastructure-agent { };
+
   inkcut = libsForQt5.callPackage ../applications/misc/inkcut { };
 
   inklingreader = callPackage ../tools/misc/inklingreader { };
