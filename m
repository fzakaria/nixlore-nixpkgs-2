From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] isso: add a --version test
Date: Tue, 08 Sep 2020 09:29:46 +0000
Message-ID: <97435.patch.da58dd112a31@nixpkgs.nixlore.dev>
In-Reply-To: <97435@nixpkgs.nixlore.dev>
References: <97435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97435/commits/da58dd112a313884e21a01f8f78ae016493b0a96
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/isso/default.nix           |  4 ++++
 pkgs/servers/isso/test-show-version.nix | 11 +++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/servers/isso/test-show-version.nix

diff --git a/pkgs/servers/isso/default.nix b/pkgs/servers/isso/default.nix
index 0c43891579bf..9037d3c22991 100644
--- a/pkgs/servers/isso/default.nix
+++ b/pkgs/servers/isso/default.nix
@@ -74,6 +74,10 @@ with python3.pkgs; buildPythonApplication rec {
     ${python.interpreter} setup.py nosetests
   '';
 
+  passthru.tests = {
+    show-version = callPackage ./test-show-version.nix {};
+  };
+
   meta = with lib; {
     description = "A commenting server similar to Disqus";
     homepage = "https://posativ.org/isso/";
diff --git a/pkgs/servers/isso/test-show-version.nix b/pkgs/servers/isso/test-show-version.nix
new file mode 100644
index 000000000000..73af1f287959
--- /dev/null
+++ b/pkgs/servers/isso/test-show-version.nix
@@ -0,0 +1,11 @@
+{ stdenv, isso }:
+
+stdenv.mkDerivation {
+  name = "isso-test-show-version";
+  meta.timeout = 10;
+  buildCommand = ''
+    ${isso}/bin/isso --version | grep "${isso.version}"
+    touch $out
+  '';
+}
+
