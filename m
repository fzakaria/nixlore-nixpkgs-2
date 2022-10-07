From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.ed25519-blake2: init at 1.4
Date: Fri, 07 Oct 2022 17:59:10 +0000
Message-ID: <194954.patch.198f5229652d@nixpkgs.nixlore.dev>
In-Reply-To: <194954@nixpkgs.nixlore.dev>
References: <194954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194954/commits/198f5229652d9d7bc84e6ee5e6ff4964a6967594
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ed25519-blake2b/default.nix               | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/ed25519-blake2b/default.nix

diff --git a/pkgs/development/python-modules/ed25519-blake2b/default.nix b/pkgs/development/python-modules/ed25519-blake2b/default.nix
new file mode 100644
index 000000000000..f7decd10374f
--- /dev/null
+++ b/pkgs/development/python-modules/ed25519-blake2b/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, fetchPypi
+, pythonOlder
+, buildPythonPackage }:
+
+buildPythonPackage rec {
+  pname = "ed25519-blake2b";
+  version = "1.4";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-0aHLkDLsMHzpW0HGGUQP1NP87MGPIkA1zH1tx6fY70A=";
+  };
+
+  pythonImportsCheck = [
+    "ed25519_blake2b"
+  ];
+
+  meta = with lib; {
+    description = "Ed25519 public-key signatures (BLAKE2b fork)";
+    homepage = "https://github.com/Matoking/python-ed25519-blake2b";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny stargate01 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2698994ddfbf..f7937bad6dd8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2913,6 +2913,8 @@ in {
 
   ed25519 = callPackage ../development/python-modules/ed25519 { };
 
+  ed25519-blake2b = callPackage ../development/python-modules/ed25519-blake2b { };
+
   edalize = callPackage ../development/python-modules/edalize { };
 
   editables = callPackage ../development/python-modules/editables { };
