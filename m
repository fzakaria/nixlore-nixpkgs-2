From: "Michael Thomas" <michaelhthomas@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] md-tangle: init at 1.9.1
Date: Fri, 09 Jul 2021 17:35:49 +0000
Message-ID: <129776.patch.70bf9a2bf928@nixpkgs.nixlore.dev>
In-Reply-To: <129776@nixpkgs.nixlore.dev>
References: <129776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129776/commits/70bf9a2bf9287492e7d83118b71273759aa9e418
X-GitHub-Login: michaelhthomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/md-tangle/default.nix | 27 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/tools/md-tangle/default.nix

diff --git a/pkgs/development/tools/md-tangle/default.nix b/pkgs/development/tools/md-tangle/default.nix
new file mode 100644
index 000000000000..abf40c8bcd9a
--- /dev/null
+++ b/pkgs/development/tools/md-tangle/default.nix
@@ -0,0 +1,27 @@
+{ lib, python3Packages, fetchFromGitHub }:
+
+with python3Packages;
+
+buildPythonApplication rec {
+  pname = "md-tangle";
+  version = "1.3.0";
+  doCheck = false;
+
+  src = fetchFromGitHub {
+    owner = "joakimmj";
+    repo = "md-tangle";
+    rev = "v${version}";
+    sha256 = "1xsqbq7kbgq5r050b07ixfn5v0w61a8nwd9d0vbbyjqgc8i6m6c6"; # Fix
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+  ];
+
+  meta = with lib; {
+    description = "Generates (\"tangles\") source code from Markdown documents";
+    homepage = "https://github.com/joakimmj/md-tangle";
+    license = licenses.mit;
+    maintainers = with maintainers; [ womfoo SuperSandro2000 ]; #fix this too
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a5e28631f8d..a990a692666c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32272,4 +32272,6 @@ in
   zthrottle = callPackage ../tools/misc/zthrottle { };
 
   zktree = callPackage ../applications/misc/zktree {};
+
+  md-tangle = callPackage ../development/tools/md-tangle { };
 }
