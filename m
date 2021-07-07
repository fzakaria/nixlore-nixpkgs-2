From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pslab: init at 2.4.0
Date: Wed, 07 Jul 2021 21:10:55 +0000
Message-ID: <129578.patch.3c80b8044f0c@nixpkgs.nixlore.dev>
In-Reply-To: <129578@nixpkgs.nixlore.dev>
References: <129578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129578/commits/3c80b8044f0c386a5e2192d5597780d3457a97ce
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Including the run of playback tests (without device connected)
---
 .../python-modules/pslab/default.nix          | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/pslab/default.nix

diff --git a/pkgs/development/python-modules/pslab/default.nix b/pkgs/development/python-modules/pslab/default.nix
new file mode 100644
index 000000000000..3f0ee3a92205
--- /dev/null
+++ b/pkgs/development/python-modules/pslab/default.nix
@@ -0,0 +1,31 @@
+{ lib, buildPythonPackage, fetchFromGitHub, numpy, pyserial, scipy
+, pytest-mock, pytest, coverage}:
+
+buildPythonPackage rec {
+  pname = "pslab";
+  version = "2.4.0";
+
+  src = fetchFromGitHub {
+    owner = "fossasia";
+    repo = "pslab-python";
+    rev = "v" + version;
+    sha256 = "12n2zdbgbhrnkgf1z7hlpvgl8zycvw3qxc6fhh1srkj6j2jwvr2n";
+  };
+
+  propagatedBuildInputs = [ numpy pyserial scipy ];
+  checkInputs = [ pytest pytest-mock coverage ];
+
+  # from tox.ini
+  checkPhase = ''
+    coverage run --source pslab -m pytest
+  '';
+
+  pythonImportsCheck = [ "pslab" ];
+
+  meta = with lib; {
+    description = "The Python library for the Pocket Science Lab from FOSSASIA";
+    homepage = "https://github.com/fossasia/pslab-python";
+    license = licenses.gpl3Only;
+    maintainers = [ maintainers.viric ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e804a541330..9d04f9254480 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5577,6 +5577,8 @@ in {
 
   psd-tools = callPackage ../development/python-modules/psd-tools { };
 
+  pslab = callPackage ../development/python-modules/pslab { };
+
   psutil = callPackage ../development/python-modules/psutil { };
 
   psycopg2 = callPackage ../development/python-modules/psycopg2 { };
