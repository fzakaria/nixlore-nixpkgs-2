From: "Charlie Hanley" <charles.scott.hanley+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] python3-xcaplib: init at 2.0.1
Date: Mon, 06 Sep 2021 19:13:15 +0000
Message-ID: <136924.patch.cdec61a94972@nixpkgs.nixlore.dev>
In-Reply-To: <136924@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924/commits/cdec61a9497260bdceb809591c1805f093b2908f
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python3-xcaplib/default.nix               | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/python3-xcaplib/default.nix

diff --git a/pkgs/development/python-modules/python3-xcaplib/default.nix b/pkgs/development/python-modules/python3-xcaplib/default.nix
new file mode 100644
index 000000000000..2c265b5e3ace
--- /dev/null
+++ b/pkgs/development/python-modules/python3-xcaplib/default.nix
@@ -0,0 +1,37 @@
+{ lib, fetchFromGitHub, buildPythonPackage, isPy3k, python3-application, lxml
+, gevent, python3-eventlib }:
+
+buildPythonPackage rec {
+  pname = "python3-xcaplib";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = "python3-xcaplib";
+    rev = version;
+    sha256 = "sha256-tIHDkseFkLqrdXFPSemYfOMRRhNcqJxCgMSr2xkI/DA=";
+  };
+
+  propagatedBuildInputs = [ lxml gevent python3-eventlib python3-application ];
+
+  disabled = !isPy3k;
+
+  meta = with lib; {
+    description = "Python XCAP client library";
+    homepage = "https://github.com/AGProjects/python3-xcaplib";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ chanley ];
+    longDescription = ''
+      XCAP protocol, defined in RFC 4825, allows a client to read, write, and
+      modify application configuration data stored in XML format on a server. XCAP
+      maps XML document sub-trees and element attributes to HTTP URIs, so that
+      these components can be directly accessed by HTTP. An XCAP server used by
+      XCAP clients to store data like presence policy in combination with a SIP
+      Presence server that supports PUBLISH/SUBSCRIBE/NOTIFY SIP methods can
+      provide a complete SIP SIMPLE solution.
+
+      The XCAP client example script provided by this package can be used to
+      manage documents on an XCAP server.
+    '';
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19035307a83c..aeb252149344 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7162,6 +7162,8 @@ in {
 
   python3-sipsimple = callPackage ../development/python-modules/python3-sipsimple { };
 
+  python3-xcaplib = callPackage ../development/python-modules/python3-xcaplib { };
+
   python3-openid = callPackage ../development/python-modules/python3-openid { };
 
   python-awair = callPackage ../development/python-modules/python-awair { };
