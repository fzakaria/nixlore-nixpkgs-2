From: "Colin Arnott" <colin@urandom.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vitess: init at 15.0.1
Date: Thu, 01 Dec 2022 10:46:32 +0000
Message-ID: <203905.patch.28ba8bce93a5@nixpkgs.nixlore.dev>
In-Reply-To: <203905@nixpkgs.nixlore.dev>
References: <203905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203905/commits/28ba8bce93a5f62c51c62f6999f8520c006a6347
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #146408
---
 .../tools/database/vitess/default.nix         | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/tools/database/vitess/default.nix

diff --git a/pkgs/development/tools/database/vitess/default.nix b/pkgs/development/tools/database/vitess/default.nix
new file mode 100644
index 000000000000..15c7cb2384d4
--- /dev/null
+++ b/pkgs/development/tools/database/vitess/default.nix
@@ -0,0 +1,30 @@
+{ lib, buildGoModule, fetchFromGitHub, sqlite }:
+
+buildGoModule rec {
+  pname = "vitess";
+  version = "15.0.1";
+
+  src = fetchFromGitHub {
+    owner = "vitessio";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-na7s39Mn6Kn9+edGu8ThCuYB7ZguDGC4MDsq14bOjME=";
+  };
+
+  vendorHash = "sha256-+yCznSxv0EWoKiQIgFEQ/iUxrlQ5A1HYNkoMiRDG3ik=";
+
+  buildInputs = [ sqlite ];
+
+  subPackages = [ "go/cmd/..." ];
+
+  # integration tests require access to syslog and root
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "http://vitess.io/";
+    changelog = "https://github.com/vitessio/vitess/releases/tag/v${version}";
+    description = "A database clustering system for horizontal scaling of MySQL";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ urandom ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be3c2791aafb..a2c64df83a79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1491,6 +1491,8 @@ with pkgs;
     withNtfs = true;
   };
 
+  vitess = callPackage ../development/tools/database/vitess {};
+
   voms = callPackage ../tools/networking/voms { };
 
   vopono = callPackage ../tools/networking/vopono { };
