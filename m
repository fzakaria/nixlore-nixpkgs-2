From: "Manu [tennox]" <tennox+git@txlab.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] task-keeper: init at 0.12.2
Date: Wed, 07 Jun 2023 20:24:35 +0000
Message-ID: <236516.patch.52d258700e45@nixpkgs.nixlore.dev>
In-Reply-To: <236516@nixpkgs.nixlore.dev>
References: <236516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236516/commits/52d258700e45ccc8e462ec5374e9dd4196a0e3c3
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/task-keeper/default.nix | 26 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/misc/task-keeper/default.nix

diff --git a/pkgs/tools/misc/task-keeper/default.nix b/pkgs/tools/misc/task-keeper/default.nix
new file mode 100644
index 000000000000..c67e792030c0
--- /dev/null
+++ b/pkgs/tools/misc/task-keeper/default.nix
@@ -0,0 +1,26 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "task-keeper";
+  version = "0.12.2";
+
+  src = fetchFromGitHub {
+    # owner = "linux-china"; # upstream, depends on pending PR: https://github.com/linux-china/task-keeper/pull/2
+    owner = "tennox"; # my fork
+    repo = "task-keeper";
+    rev = "55bf587871de49cd9ac703e42218e970749a689a";
+    hash = "sha256-P6RUENjK2UQ5/utW2umBTVnahf1xvbvLa3PMaD/2B6I=";
+  };
+
+  cargoLock = {
+    lockFile = "${src}/Cargo.lock";
+  };
+  doCheck = false; # tests depend on many packages (java, node, python, sbt, ...) - which I'm not currently willing to set up 😅
+
+  meta = with lib; {
+    homepage = "https://github.com/linux-china/task-keeper";
+    description = "A cli to manage tasks from different task runners or package managers";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ tennox ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8332be7a9106..6da7e7d68af8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1753,6 +1753,8 @@ with pkgs;
 
   systeroid = callPackage ../tools/system/systeroid { };
 
+  task-keeper = callPackage ../tools/misc/task-keeper { };
+
   tauon = callPackage ../applications/audio/tauon { };
 
   tere = callPackage ../tools/misc/tere { };
