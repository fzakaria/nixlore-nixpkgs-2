From: "DCsunset" <DCsunset@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] commit-and-tag-version: init at 11.2.2
Date: Thu, 03 Aug 2023 01:51:00 +0000
Message-ID: <246887.patch.eac499ee3f44@nixpkgs.nixlore.dev>
In-Reply-To: <246887@nixpkgs.nixlore.dev>
References: <246887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246887/commits/eac499ee3f446256ebc47234e8830a878464fccb
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/commit-and-tag-version/default.nix  | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/tools/commit-and-tag-version/default.nix

diff --git a/pkgs/development/tools/commit-and-tag-version/default.nix b/pkgs/development/tools/commit-and-tag-version/default.nix
new file mode 100644
index 000000000000..80c8d15933e0
--- /dev/null
+++ b/pkgs/development/tools/commit-and-tag-version/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+}:
+
+buildNpmPackage rec {
+  pname = "commit-and-tag-version";
+  version = "11.2.2";
+
+  src = fetchFromGitHub {
+    owner = "absolute-version";
+    repo = "commit-and-tag-version";
+    rev = "v${version}";
+    hash = "sha256-1oX0zijmGj+dQO+18bU/Oi4NVOf8Z652Sj2LJS8CxxY=";
+  };
+
+  npmDepsHash = "sha256-JNJATd8P98YKS5rHhmZgpewm8PPyZLKUtXSWZR6gLOY=";
+
+  dontNpmBuild = true;
+
+  meta = with lib; {
+    description = "A utility for versioning using semver and CHANGELOG generation powered by Conventional Commits";
+    homepage = "https://github.com/absolute-version/commit-and-tag-version";
+    license = licenses.isc;
+    maintainers = with maintainers; [ DCsunset ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0109d702efac..db4fa5397e67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -491,6 +491,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security CoreServices;
   };
 
+  commit-and-tag-version = callPackage ../development/tools/commit-and-tag-version { };
+
   conftest = callPackage ../development/tools/conftest { };
 
   coldsnap = callPackage ../tools/admin/coldsnap {
