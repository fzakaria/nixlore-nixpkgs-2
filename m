From: "Producer Matt" <58014742+ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3_regc: init at 3.10.11
Date: Fri, 23 Jun 2023 19:09:00 +0000
Message-ID: <239436.patch.67a002915d04@nixpkgs.nixlore.dev>
In-Reply-To: <239436@nixpkgs.nixlore.dev>
References: <239436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239436/commits/67a002915d04e2cfd8ede5fc4311a9352e9c6ea6
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/regcpython/3-10.nix   | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/regcpython/3-10.nix

diff --git a/pkgs/development/interpreters/python/regcpython/3-10.nix b/pkgs/development/interpreters/python/regcpython/3-10.nix
new file mode 100644
index 000000000000..dc01723f6adf
--- /dev/null
+++ b/pkgs/development/interpreters/python/regcpython/3-10.nix
@@ -0,0 +1,31 @@
+{ config, lib, pkgs, ... }:
+
+(pkgs.python310.overrideAttrs (old: {
+  src = pkgs.fetchFromGitHub {
+    owner = "zq1997";
+    repo = "RegCPython";
+    rev = "a589237a3e306ab9c6c9a24e2971e850f7ebacb6";
+    sha256 = "sha256-baHSTh0JRuAiG0HORk0NlCDmIB4njW00tPNOF0lXu60=";
+  };
+  version = "3.10.11_regc";
+  meta = {
+    description = "A register-based version of CPython";
+    longDescription = ''
+      - compile it as you would compile CPython,
+      - install it like you would install CPython,
+      - use it as you you would use CPython,
+      - but RegCPython is faster.
+    '';
+    homepage = "https://github.com/zq1997/RegCPython";
+    changelog = "https://github.com/zq1997/RegCPython/commit/a589237a3e306ab9c6c9a24e2971e850f7ebacb6";
+    maintainers = with lib.maintainers; [ ProducerMatt ];
+  };
+})).override {
+  sourceVersion = {
+    major = "3";
+    minor = "10";
+    path = "11";
+    patch = "";
+    suffix = "_regc";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19805c0d4c8a..d98b1a57475a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17400,6 +17400,9 @@ with pkgs;
   pythonInterpreters = callPackage ./../development/interpreters/python { };
   inherit (pythonInterpreters) python27 python38 python39 python310 python311 python312 python3Minimal pypy27 pypy39 pypy38 pypy37 rustpython;
 
+  python310_regc = callPackage ./../development/interpreters/python/regcpython/3-10.nix { };
+  python3_regc = python310_regc;
+
   # List of extensions with overrides to apply to all Python package sets.
   pythonPackagesExtensions = [ ];
   # Python package sets.
