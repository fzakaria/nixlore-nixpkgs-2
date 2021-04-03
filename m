From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python-tap: init at 3.0
Date: Sat, 03 Apr 2021 22:48:06 +0000
Message-ID: <118439.patch.1c10bb68aa1c@nixpkgs.nixlore.dev>
In-Reply-To: <118439@nixpkgs.nixlore.dev>
References: <118439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118439/commits/1c10bb68aa1c96f2b8ce209319d3eeb407bbb9ce
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module need for testsuite of gnome tracker
---
 .../python-modules/python-tap/default.nix     | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-tap/default.nix

diff --git a/pkgs/development/python-modules/python-tap/default.nix b/pkgs/development/python-modules/python-tap/default.nix
new file mode 100644
index 000000000000..fd366a7d080d
--- /dev/null
+++ b/pkgs/development/python-modules/python-tap/default.nix
@@ -0,0 +1,21 @@
+{ lib, buildPythonPackage, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  pname = "python-tap";
+  version = "3.0";
+
+  src = fetchFromGitHub {
+    owner = "python-tap";
+    repo = "tappy";
+    rev = "v${version}";
+    sha256 = "sha256-KKuIIG5IRsVIWxFv+amn/fo7CFMkQW3hbCA0ygJROyc=";
+  };
+
+  meta = with lib; {
+    description = "Pythonic API to Linux uinput kernel module";
+    homepage = "https://github.com/python-tap/tappy";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ avnik ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19442dff09d3..ac1c7932dba8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8128,6 +8128,8 @@ in {
 
   tahoma-api = callPackage ../development/python-modules/tahoma-api { };
 
+  tap = callPackage ../development/python-modules/python-tap { };
+
   tarman = callPackage ../development/python-modules/tarman { };
 
   tasklib = callPackage ../development/python-modules/tasklib { };
