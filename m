From: "Chris Montgomery" <chris@cdom.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lint-staged: init at v13.0.3
Date: Wed, 16 Nov 2022 20:48:01 +0000
Message-ID: <201549.patch.d04f245ee6bc@nixpkgs.nixlore.dev>
In-Reply-To: <201549@nixpkgs.nixlore.dev>
References: <201549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201549/commits/d04f245ee6bcdb89e1d7e0741f1cb2da1d3717a2
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/lint-staged/default.nix        | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/tools/misc/lint-staged/default.nix

diff --git a/pkgs/development/tools/misc/lint-staged/default.nix b/pkgs/development/tools/misc/lint-staged/default.nix
new file mode 100644
index 000000000000..d75bec4ae0df
--- /dev/null
+++ b/pkgs/development/tools/misc/lint-staged/default.nix
@@ -0,0 +1,26 @@
+{ lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+buildNpmPackage rec {
+  pname = "lint-staged";
+  version = "13.0.3";
+
+  src = fetchFromGitHub {
+    owner = "okonet";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-gQrgDX0+fpLz4Izrw29ChwBUXXXrUyZqV7BWtz9Ru8k=";
+  };
+
+  npmDepsHash = "sha256-n8UAupSb8fA+1oemKAVZEGs024ToRTNUTWKz1V88I/o=";
+
+  dontNpmBuild = true;
+
+  meta = with lib; {
+    description = "Run linters on git staged files";
+    homepage = "https://github.com/okonet/lint-staged";
+    license = licenses.mit;
+    maintainers = with maintainers; [ montchr ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc052e938a44..3c53179a49c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -506,6 +506,8 @@ with pkgs;
 
   html5validator = python3Packages.callPackage ../applications/misc/html5validator { };
 
+  lint-staged = callPackage ../development/tools/misc/lint-staged { };
+
   buildcatrust = with python3.pkgs; toPythonApplication buildcatrust;
 
   probe-rs-cli = callPackage ../development/tools/rust/probe-rs-cli {
