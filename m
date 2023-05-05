From: =?utf-8?q?Batuhan_Apayd=C4=B1n?= <batuhan.apaydin@trendyol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k8sgpt: init at 0.2.9
Date: Fri, 05 May 2023 21:54:13 +0000
Message-ID: <230215.patch.facab02e0f26@nixpkgs.nixlore.dev>
In-Reply-To: <230215@nixpkgs.nixlore.dev>
References: <230215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230215/commits/facab02e0f2698a5d8535e3715044ba20250cd61
X-GitHub-Login: developer-guy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Batuhan Apaydın <batuhan.apaydin@trendyol.com>
---
 pkgs/development/tools/k8sgpt/default.nix | 41 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/tools/k8sgpt/default.nix

diff --git a/pkgs/development/tools/k8sgpt/default.nix b/pkgs/development/tools/k8sgpt/default.nix
new file mode 100644
index 000000000000..1df14d87efde
--- /dev/null
+++ b/pkgs/development/tools/k8sgpt/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+}:
+
+buildGoModule rec {
+  pname = "k8sgpt";
+  version = "0.2.9";
+
+  src = fetchFromGitHub {
+    owner = "k8sgpt-ai";
+    repo = "k8sgpt";
+    rev = "v${version}";
+    hash = "sha256-tS0yoMK1F4QxG0XLFYjs180jyF7qb7JMbYESBD2PPg0=";
+  };
+
+  vendorHash = "sha256-nutpoc8UAPXgvBr4hUTYq9/d5OQXGOl3QNtaWhH9Cpw=";
+
+  CGO_ENABLED = 0;
+  GO111MODULE = "on";
+  GOFLAGS = "-trimpath";
+
+  subPackages = [ "./main.go" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-buildid="
+    "-X main.version={{.Version}}=${version}"
+  ];
+
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/k8sgpt-ai/k8sgpt";
+    changelog = "https://github.com/k8sgpt-ai/k8sgpt/releases/tag/v${version}";
+    description = "Giving Kubernetes Superpowers to everyone";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ developer-guy ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b40c522faff6..4fc4c55dc0e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28134,6 +28134,8 @@ with pkgs;
 
   koreader = callPackage ../applications/misc/koreader { };
 
+  k8sgpt = callPackage ../development/tools/k8sgpt { };
+
   kreative-square-fonts = callPackage ../data/fonts/kreative-square-fonts { };
 
   la-capitaine-icon-theme = callPackage ../data/icons/la-capitaine-icon-theme {
