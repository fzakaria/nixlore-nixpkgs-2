From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <fdschonborn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] surgescript: init at 0.5.6.1
Date: Sat, 06 May 2023 19:00:47 +0000
Message-ID: <230379.patch.181fe1bc0fe7@nixpkgs.nixlore.dev>
In-Reply-To: <230379@nixpkgs.nixlore.dev>
References: <230379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230379/commits/181fe1bc0fe7e4ababfc5cf2549564c9041378b9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <fdschonborn@gmail.com>
---
 .../libraries/surgescript/default.nix         | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/surgescript/default.nix

diff --git a/pkgs/development/libraries/surgescript/default.nix b/pkgs/development/libraries/surgescript/default.nix
new file mode 100644
index 000000000000..95302cf8c820
--- /dev/null
+++ b/pkgs/development/libraries/surgescript/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "surgescript";
+  version = "0.5.6.1";
+
+  src = fetchFromGitHub {
+    owner = "alemart";
+    repo = "surgescript";
+    rev = "v${version}";
+    hash = "sha256-0mgfam1zJfDGG558Vo1TysE2ehPD30XCP/j3GMnqN9w=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = with lib; {
+    description = "SurgeScript: a scripting language for games";
+    homepage = "https://docs.opensurge2d.org/";
+    changelog = "https://github.com/alemart/surgescript/blob/${src.rev}/CHANGES.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ federicoschonborn ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac013888f76c..02cb23e0da26 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23990,6 +23990,8 @@ with pkgs;
     python = python3;
   };
 
+  surgescript = callPackage ../development/libraries/surgescript { };
+
   sutils = callPackage ../tools/misc/sutils { };
 
   svrcore = callPackage ../development/libraries/svrcore { };
