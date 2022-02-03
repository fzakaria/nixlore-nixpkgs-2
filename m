From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.socksio: init at 1.0.0
Date: Thu, 03 Feb 2022 14:56:52 +0000
Message-ID: <157996.patch.9dd9197af1dc@nixpkgs.nixlore.dev>
In-Reply-To: <157996@nixpkgs.nixlore.dev>
References: <157996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157996/commits/9dd9197af1dcd4a497e8f4828cfd4373f55cbc0e
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/socksio/default.nix        | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/socksio/default.nix

diff --git a/pkgs/development/python-modules/socksio/default.nix b/pkgs/development/python-modules/socksio/default.nix
new file mode 100644
index 000000000000..1ef04c0c2aee
--- /dev/null
+++ b/pkgs/development/python-modules/socksio/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "socksio";
+  version = "1.0.0";
+  format = "flit";
+
+  src = fetchFromGitHub {
+    owner = "sethmlarson";
+    repo = "socksio";
+    rev = version;
+    sha256 = "sha256-Q5EFEyRXbhMzJbKGwkZxW7Trs43BpumgOhx5360TKJ8=";
+  };
+
+  checkInputs = [ pytestCheckHook ];
+  pytestFlagsArray = [
+    # clear coverage options from default options
+    "--override-ini addopts="
+  ];
+
+  meta = with lib; {
+    description = "Sans-I/O implementation of SOCKS4, SOCKS4A, and SOCKS5";
+    homepage = "https://github.com/sethmlarson/socksio";
+    license = licenses.mit;
+    maintainers = with maintainers; [ drewrisinger ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index afe94f2645f1..60a0d678907d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9182,6 +9182,8 @@ in {
 
   sockjs-tornado = callPackage ../development/python-modules/sockjs-tornado { };
 
+  socksio = callPackage ../development/python-modules/socksio { };
+
   socksipy-branch = callPackage ../development/python-modules/socksipy-branch { };
 
   soco = callPackage ../development/python-modules/soco { };
