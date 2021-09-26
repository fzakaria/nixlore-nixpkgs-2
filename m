From: "Charlie Hanley" <charles.scott.hanley+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python3-xcaplib: init at 2.0.1
Date: Sun, 26 Sep 2021 19:52:56 +0000
Message-ID: <139563.patch.d46bc8c173b8@nixpkgs.nixlore.dev>
In-Reply-To: <139563@nixpkgs.nixlore.dev>
References: <139563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139563/commits/d46bc8c173b8b65a462638e1b27514692d851124
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python3-xcaplib/default.nix               | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/python3-xcaplib/default.nix

diff --git a/pkgs/development/python-modules/python3-xcaplib/default.nix b/pkgs/development/python-modules/python3-xcaplib/default.nix
new file mode 100644
index 000000000000..96d761410d04
--- /dev/null
+++ b/pkgs/development/python-modules/python3-xcaplib/default.nix
@@ -0,0 +1,39 @@
+{ lib, fetchFromGitHub, buildPythonPackage, isPy3k, python3-application, lxml
+, gevent, python3-eventlib }:
+
+buildPythonPackage rec {
+  pname = "python3-xcaplib";
+  version = "2.0.1";
+
+  disabled = !isPy3k;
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
+  pythonImportsCheck = [ "xcaplib" ];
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
index 0f5dc551e472..f7ee9d1b5282 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7223,6 +7223,8 @@ in {
 
   python3-saml = callPackage ../development/python-modules/python3-saml { };
 
+  python3-xcaplib = callPackage ../development/python-modules/python3-xcaplib { };
+
   python-axolotl = callPackage ../development/python-modules/python-axolotl { };
 
   python-axolotl-curve25519 = callPackage ../development/python-modules/python-axolotl-curve25519 { };
