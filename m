From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3.pkgs.dns-messages: init at 1.0.0
Date: Fri, 23 Dec 2022 13:03:16 +0000
Message-ID: <207413.patch.ce4ebbb775d2@nixpkgs.nixlore.dev>
In-Reply-To: <207413@nixpkgs.nixlore.dev>
References: <207413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207413/commits/ce4ebbb775d23aef0871c87d6da873621493ada9
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dns-messages/default.nix   | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/dns-messages/default.nix

diff --git a/pkgs/development/python-modules/dns-messages/default.nix b/pkgs/development/python-modules/dns-messages/default.nix
new file mode 100644
index 000000000000..fb51f941fb3f
--- /dev/null
+++ b/pkgs/development/python-modules/dns-messages/default.nix
@@ -0,0 +1,23 @@
+{ buildPythonPackage, fetchPypi, lib }:
+
+buildPythonPackage rec {
+  pname = "dns-messages";
+  version = "1.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-00gjYwEUeizid/kXxGV2WjBzO/PCpDjV2hMmYUdjPd4=";
+  };
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "dns_messages" ];
+
+  meta = {
+    description = "A Python3 library for parsing and generating DNS messages";
+    homepage = "https://github.com/wahlflo/dns-messages";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.symphorien ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 722c750e8c1b..4d4fd7e92c1e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2696,6 +2696,8 @@ self: super: with self; {
 
   dnspython = callPackage ../development/python-modules/dnspython { };
 
+  dns-messages = callPackage ../development/python-modules/dns-messages { };
+
   doc8 = callPackage ../development/python-modules/doc8 { };
 
   docformatter = callPackage ../development/python-modules/docformatter { };
