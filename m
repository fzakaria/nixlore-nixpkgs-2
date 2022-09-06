From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exportarr: switch category
Date: Tue, 06 Sep 2022 09:21:35 +0000
Message-ID: <189983.patch.acd6ceaf096d@nixpkgs.nixlore.dev>
In-Reply-To: <189983@nixpkgs.nixlore.dev>
References: <189983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189983/commits/acd6ceaf096df7ccd321b202409b385d09a6a130
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied suggestions[1] from @mweinelt and did a small refactor.

[1]: https://github.com/NixOS/nixpkgs/pull/183772#issuecomment-1237014790
---
 pkgs/servers/monitoring/exportarr/default.nix | 38 -------------------
 .../prometheus/exportarr/default.nix          | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 39 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/servers/monitoring/exportarr/default.nix
 create mode 100644 pkgs/servers/monitoring/prometheus/exportarr/default.nix

diff --git a/pkgs/servers/monitoring/exportarr/default.nix b/pkgs/servers/monitoring/exportarr/default.nix
deleted file mode 100644
index 911708a53c0c..000000000000
--- a/pkgs/servers/monitoring/exportarr/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib
-, stdenv
-, buildGoModule
-, fetchFromGitHub
-}:
-
-buildGoModule rec {
-  pname = "exportarr";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "onedr0p";
-    repo = "exportarr";
-    rev = "v${version}";
-    hash = "sha256-KTuOhyBFS6fgA9N70vq+5fJIGVsgEZ7Uxls8efqLuII=";
-  };
-
-  vendorSha256 = "sha256-Yox3LAVbTZqsDmk45uSuKgITRz3zE+HTAKxVf9wdtjE=";
-
-  subPackages = [ "cmd/exportarr" ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ] ++ lib.optionals stdenv.isLinux [
-    "-extldflags=-static"
-  ];
-
-  tags = lib.optionals stdenv.isLinux [ "netgo" ];
-
-  meta = with lib; {
-    description = "AIO Prometheus Exporter for Sonarr, Radarr or Lidarr";
-    homepage = "https://github.com/onedr0p/exportarr";
-    changelog = "https://github.com/onedr0p/exportarr/releases/tag/${src.rev}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ azahi ];
-  };
-}
diff --git a/pkgs/servers/monitoring/prometheus/exportarr/default.nix b/pkgs/servers/monitoring/prometheus/exportarr/default.nix
new file mode 100644
index 000000000000..f0ca48ac5bd5
--- /dev/null
+++ b/pkgs/servers/monitoring/prometheus/exportarr/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenv
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "exportarr";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "onedr0p";
+    repo = "exportarr";
+    rev = "v${version}";
+    sha256 = "sha256-KTuOhyBFS6fgA9N70vq+5fJIGVsgEZ7Uxls8efqLuII=";
+  };
+
+  vendorSha256 = "sha256-Yox3LAVbTZqsDmk45uSuKgITRz3zE+HTAKxVf9wdtjE=";
+
+  subPackages = [ "cmd/exportarr" ];
+
+  CGO_ENABLE = 0;
+
+  ldflags = [ "-s" "-w" ];
+
+  tags = lib.optionals stdenv.isLinux [ "netgo" ];
+
+  # There are no tests for this package.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "AIO Prometheus Exporter for Sonarr, Radarr or Lidarr";
+    homepage = "https://github.com/onedr0p/exportarr";
+    changelog = "https://github.com/onedr0p/exportarr/releases/tag/${src.rev}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ azahi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e74db21f7572..a7a297621b5b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6178,7 +6178,7 @@ with pkgs;
 
   expect = callPackage ../tools/misc/expect { };
 
-  exportarr = callPackage ../servers/monitoring/exportarr { };
+  exportarr = callPackage ../servers/monitoring/prometheus/exportarr { };
 
   expliot = callPackage ../tools/security/expliot { };
 
