From: "n3oney" <neo@neoney.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prettierd: init at 0.23.3
Date: Sat, 13 May 2023 18:15:15 +0000
Message-ID: <231712.patch.bff93b355595@nixpkgs.nixlore.dev>
In-Reply-To: <231712@nixpkgs.nixlore.dev>
References: <231712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231712/commits/bff93b3555959124a1ede0084fe7c2d1557b2999
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/prettierd/default.nix | 33 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/tools/prettierd/default.nix

diff --git a/pkgs/development/tools/prettierd/default.nix b/pkgs/development/tools/prettierd/default.nix
new file mode 100644
index 000000000000..2b0f60676a62
--- /dev/null
+++ b/pkgs/development/tools/prettierd/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  mkYarnPackage,
+  fetchFromGitHub,
+}:
+mkYarnPackage rec {
+  pname = "prettierd";
+  version = "0.23.3";
+
+  src = fetchFromGitHub {
+    owner = "fsouza";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-M9VA67Ix2aKS5V0cA0cFPXkASoAyFxW6rEopSYXtyiA=";
+  };
+
+  packageJSON = "${src}/package.json";
+  yarnLock = "${src}/yarn.lock";
+
+  buildPhase = ''
+    yarn build
+  '';
+
+  distPhase = "true";
+
+  meta = with lib; {
+    mainProgram = "prettier";
+    description = "prettier, as a daemon, for improved formatting speed.";
+    homepage = "https://github.com/fsouza/prettierd";
+    license = licenses.isc;
+    maintainers = with maintainers; [NotAShelf n3oney];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e91d5c80b64c..491c17abf0a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3569,6 +3569,8 @@ with pkgs;
 
   platformsh = callPackage ../misc/platformsh { };
 
+  prettierd = callPackage ../development/tools/prettierd { };
+
   inherd-quake = callPackage ../applications/misc/inherd-quake {
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;
   };
