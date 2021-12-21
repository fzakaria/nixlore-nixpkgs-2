From: "Dzmitry Malyshau" <kvark@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuzzfetch: init at 2.0.0
Date: Tue, 21 Dec 2021 15:46:21 +0000
Message-ID: <151590.patch.02e84f69b868@nixpkgs.nixlore.dev>
In-Reply-To: <151590@nixpkgs.nixlore.dev>
References: <151590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151590/commits/02e84f69b8681ea25500b458192916e1da8734a3
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fuzzfetch/default.nix | 47 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/misc/fuzzfetch/default.nix

diff --git a/pkgs/applications/misc/fuzzfetch/default.nix b/pkgs/applications/misc/fuzzfetch/default.nix
new file mode 100644
index 000000000000..82c952cdcbe0
--- /dev/null
+++ b/pkgs/applications/misc/fuzzfetch/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonApplication
+, fetchPypi
+# build inputs
+, pytz
+, requests
+, setuptools
+# check inputs
+, freezegun
+, pytestCheckHook
+, requests-mock
+}:
+
+buildPythonApplication rec {
+  pname = "fuzzfetch";
+  version = "2.0.0";
+
+  src = fetchPypi {
+    pname = "fuzzfetch";
+    inherit version;
+    sha256 = "sha256-u5K0HW//cj3T2VG9ufPH8mF4gn+xxIv2f2KnDbDZ61I=";
+  };
+
+  propagatedBuildInputs = [
+    pytz
+    requests
+    setuptools
+  ];
+  checkInputs = [
+    freezegun
+    pytestCheckHook
+    requests-mock
+  ];
+
+  meta = with lib; {
+    description = "Tool for retrieving builds from the Firefox-CI Taskcluster instance";
+    longDescription = ''
+      Fuzzfetch can be used to retrieve nearly any build type indexed by Firefox-CI.
+      This includes AddressSanitizer, ThreadSanitizer, Valgrind, debug, and Fuzzing
+      builds for both Firefox and Spidermonkey.
+    '';
+    homepage = "https://github.com/MozillaSecurity/fuzzfetch";
+    license = licenses.mpl20;
+    maintainers = [ maintainers.kvark ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4383671e3890..0b6efa84e047 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5481,6 +5481,8 @@ with pkgs;
 
   fusuma = callPackage ../tools/inputmethods/fusuma {};
 
+  fuzzfetch = python3Packages.callPackage ../applications/misc/fuzzfetch { };
+
   fdbPackages = dontRecurseIntoAttrs (callPackage ../servers/foundationdb {
     openjdk = openjdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
   });
