From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katafygio: init at 0.8.3
Date: Wed, 17 Aug 2022 18:48:45 +0000
Message-ID: <187156.patch.f430fa8bcde2@nixpkgs.nixlore.dev>
In-Reply-To: <187156@nixpkgs.nixlore.dev>
References: <187156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187156/commits/f430fa8bcde2f0bfce5d38e7a505b52939d6bb80
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/katafygio/default.nix  | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/katafygio/default.nix

diff --git a/pkgs/applications/networking/cluster/katafygio/default.nix b/pkgs/applications/networking/cluster/katafygio/default.nix
new file mode 100644
index 000000000000..422ccfef6e21
--- /dev/null
+++ b/pkgs/applications/networking/cluster/katafygio/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "katafygio";
+  version = "0.8.3";
+
+  src = fetchFromGitHub {
+    owner = "bpineau";
+    repo = "katafygio";
+    rev = "v${version}";
+    sha256 = "sha256-fRMXRKr620l7Y6uaYur3LbCGgLeSJ27zEGK0Zq7LZEY=";
+  };
+
+  vendorSha256 = "sha256-4hf6OueNHkReXdn9RuO4G4Zrpghp45YkuEwmci4wjz8=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/bpineau/katafygio/cmd.version=${version}"
+  ];
+
+  meta = with lib; {
+    inherit (src.meta) homepage;
+    description = "Dump, or continuously backup Kubernetes objects as yaml files in git";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jpetrucciani ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78c71be382f8..6bd34c8cda23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16310,6 +16310,8 @@ with pkgs;
 
   karate = callPackage ../development/tools/karate { };
 
+  katafygio = callPackage ../applications/networking/cluster/katafygio { };
+
   kati = callPackage ../development/tools/build-managers/kati { };
 
   kcat = callPackage ../development/tools/kcat { };
