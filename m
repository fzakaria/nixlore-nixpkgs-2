From: "Tristan Helmich (omniIT)" <tristan.helmich@omniit.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.expiringdict: init at 1.2.1
Date: Fri, 10 Jul 2020 08:46:06 +0000
Message-ID: <92836.patch.a6b19e91930a@nixpkgs.nixlore.dev>
In-Reply-To: <92836@nixpkgs.nixlore.dev>
References: <92836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92836/commits/a6b19e91930a59abecefe89b92381633a31409b0
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/expiringdict/default.nix   | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/expiringdict/default.nix

diff --git a/pkgs/development/python-modules/expiringdict/default.nix b/pkgs/development/python-modules/expiringdict/default.nix
new file mode 100644
index 000000000000..2887d063cdfb
--- /dev/null
+++ b/pkgs/development/python-modules/expiringdict/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildPythonPackage, fetchFromGitHub, python, nose, mock, coveralls, dill }:
+
+buildPythonPackage rec {
+  pname = "expiringdict";
+  version = "1.2.1";
+  disabled = !python.isPy3k;
+
+  src = fetchFromGitHub {
+    owner = "mailgun";
+    repo = "expiringdict";
+    rev = "v${version}";
+    sha256 = "07g1vxznmim78bankfl9brr01s31sksdcpwynq1yryh6xw9ri5xs";
+  };
+
+  checkInputs = [ coveralls dill mock nose ];
+  checkPhase = ''
+    nosetests -v
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Dictionary with auto-expiring values for caching purposes";
+    homepage = "https://github.com/mailgun/expiringdict";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fadenb ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa249842ef9c..39249a99acba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -701,6 +701,8 @@ in {
 
   exchangelib = callPackage ../development/python-modules/exchangelib { };
 
+  expiringdict = callPackage ../development/python-modules/expiringdict { };
+
   dcmstack = callPackage ../development/python-modules/dcmstack { };
 
   dbus-python = callPackage ../development/python-modules/dbus {
