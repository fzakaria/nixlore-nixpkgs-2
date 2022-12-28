From: "Lars Rasmusson" <Lars.Rasmusson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.chemicals: init at 1.1.2
Date: Wed, 28 Dec 2022 17:11:24 +0000
Message-ID: <208130.patch.f96679183f52@nixpkgs.nixlore.dev>
In-Reply-To: <208130@nixpkgs.nixlore.dev>
References: <208130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208130/commits/f96679183f52a0fa42d9b26654a110474215c992
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chemicals/default.nix      | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/chemicals/default.nix

diff --git a/pkgs/development/python-modules/chemicals/default.nix b/pkgs/development/python-modules/chemicals/default.nix
new file mode 100644
index 000000000000..a8155df9830e
--- /dev/null
+++ b/pkgs/development/python-modules/chemicals/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, numpy
+, pandas
+, scipy
+, fluids
+}:
+buildPythonPackage rec {
+  pname = "chemicals";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "CalebBell";
+    repo = "chemicals";
+    rev = "9b841f18accf87e97cc2c4bb73aea3ad1e198f67";
+    hash = "sha256-4JDmfIqE99XrCUtTAZ8Hnicc+6K42EmPpwx6tKYn6dQ=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    pandas
+    scipy
+    fluids
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/CalebBell/chemicals";
+    description = "An extensive compilation of pure component chemical data";
+    license = licenses.mit;
+    maintainers = with maintainers; [ larsr ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e12db0f4539d..fdbdb1f1c384 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1681,6 +1681,8 @@ self: super: with self; {
 
   cheetah3 = callPackage ../development/python-modules/cheetah3 { };
 
+  chemicals = callPackage ../development/python-modules/chemicals { };
+
   cheroot = callPackage ../development/python-modules/cheroot { };
 
   cherrypy = callPackage ../development/python-modules/cherrypy { };
