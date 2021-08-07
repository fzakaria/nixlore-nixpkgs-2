From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.norbert: init at 0.2.1
Date: Sat, 07 Aug 2021 19:03:16 +0000
Message-ID: <133039.patch.a3c68a733caa@nixpkgs.nixlore.dev>
In-Reply-To: <133039@nixpkgs.nixlore.dev>
References: <133039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133039/commits/a3c68a733caae2c5eb1118f14d389709cfd9de98
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/norbert/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/norbert/default.nix

diff --git a/pkgs/development/python-modules/norbert/default.nix b/pkgs/development/python-modules/norbert/default.nix
new file mode 100644
index 000000000000..c7bc04aa71a6
--- /dev/null
+++ b/pkgs/development/python-modules/norbert/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, scipy
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "norbert";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "sigsep";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1hr030a8wgb5ndvlcng7ng0cjs1ggnb9vbmp9dwkjyyswn1ga1jd";
+  };
+
+  propagatedBuildInputs = [ scipy ];
+
+  checkInputs = [ pytestCheckHook ];
+  preCheck = ''
+    substituteInPlace setup.cfg --replace '--pep8' ""
+  '';
+  pytestFlagsArray = [ "tests/" ];
+
+  pythonImportsCheck = [ "norbert" ];
+
+  meta = with lib; {
+    description = "Painless Wiener Filters";
+    homepage = "https://sigsep.github.io/norbert/";
+    license = licenses.mit;
+    maintainers = [ maintainers.ris ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b4e475075a12..8658b3435383 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4861,6 +4861,8 @@ in {
 
   noiseprotocol = callPackage ../development/python-modules/noiseprotocol { };
 
+  norbert = callPackage ../development/python-modules/norbert { };
+
   normality = callPackage ../development/python-modules/normality { };
 
   nose2 = callPackage ../development/python-modules/nose2 { };
