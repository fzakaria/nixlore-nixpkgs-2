From: "Nikola Knezevic" <nikola.knezevic@imc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zq: init at v1.2.0
Date: Thu, 28 Apr 2022 10:33:29 +0000
Message-ID: <170764.patch.8a7327191144@nixpkgs.nixlore.dev>
In-Reply-To: <170764@nixpkgs.nixlore.dev>
References: <170764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170764/commits/8a73271911445fc2206b6572956dd578beb227ef
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds zq, a part of the zed project https://zed.brimdata.io/.

zq is a command-line tool that uses the Zed language for pipeline-style
search and analytics. zq can query a variety of data formats in files,
over HTTP, or in S3 storage. It is particularly fast when operating on
data in the Zed-native ZNG format.

The zq design philosophy blends the query/search-tool approach of jq,
awk, and grep with the command-line, embedded database approach of
sqlite and duckdb.
---
 pkgs/development/tools/zq/default.nix | 34 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/tools/zq/default.nix

diff --git a/pkgs/development/tools/zq/default.nix b/pkgs/development/tools/zq/default.nix
new file mode 100644
index 000000000000..956ce70b41b0
--- /dev/null
+++ b/pkgs/development/tools/zq/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, buildGoModule
+, testers
+, zq
+}:
+
+buildGoModule rec {
+  pname = "zq";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "brimdata";
+    repo = "zed";
+    rev = "v${version}";
+    hash = "sha256-BK4LB37jr/9O0sjYgFtnEkbFqTsp/1+hcmCNMFDPiPM=";
+  };
+
+  vendorSha256 = "sha256-oAkQRUaEP/RNjpDH4U8XFVokf7KiLk0OWMX+U7qny70=";
+
+  subPackages = [ "cmd/zq" ];
+
+  ldflags = [ "-s" "-X" "github.com/brimdata/zed/cli.Version=${version}" ];
+
+  passthru.tests = testers.testVersion { package = zq; };
+
+  meta = with lib; {
+    description = "A command-line tool for processing data in diverse input formats, providing search, analytics, and extensive transformations using the Zed language";
+    homepage = "https://zed.brimdata.io";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ knl ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39a56d96e964..dbc501c83ef5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1356,6 +1356,8 @@ with pkgs;
 
   breitbandmessung = callPackage ../applications/networking/breitbandmessung { };
 
+  zq = callPackage ../development/tools/zq { buildGoModule = buildGo118Module; };
+
   ### APPLICATIONS/EMULATORS
 
   atari800 = callPackage ../applications/emulators/atari800 { };
