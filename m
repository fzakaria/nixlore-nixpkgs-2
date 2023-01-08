From: "glyph" <mail@strangegly.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cookbook: Init at 1.0.0
Date: Sun, 08 Jan 2023 17:29:03 +0000
Message-ID: <209725.patch.de4f4f711c6d@nixpkgs.nixlore.dev>
In-Reply-To: <209725@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725/commits/de4f4f711c6d3b50107400ec8a1ea78611f045f3
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/cookbook/default.nix  | 30 ++++++++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/servers/cookbook/default.nix

diff --git a/pkgs/servers/cookbook/default.nix b/pkgs/servers/cookbook/default.nix
new file mode 100644
index 000000000000..667656b80293
--- /dev/null
+++ b/pkgs/servers/cookbook/default.nix
@@ -0,0 +1,30 @@
+{ lib, fetchFromGitHub, pythonPackages, buildPythonPackage }:
+
+buildPythonPackage rec {
+  pname = "cookbook";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "strangeglyph";
+    repo = "cookbook";
+    rev = "v${version}";
+    sha256 = "sha256-ylpQweY1uhzk8vINGGNrQpS/jkVnAWeY9YZfD/i3zdE=";
+  };
+
+  propagatedBuildInputs = with pythonPackages; [ flask ruamel-yaml ];
+
+  pythonImportsCheck = [ "flask" "ruamel.yaml" ];
+  doCheck = false; # the package provides no checks
+
+  postInstall = ''
+    cp -r $src/cookbook/static $out/static
+    echo "from cookbook import app" > $out/wsgi.py
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/strangeglyph/cookbook";
+    description = "Flask application to serve recipes";
+    license = licenses.mit;
+    maintainers = [ maintainers.strangeglyph ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ebe6312d91b..ee1e550bb88a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1979,6 +1979,8 @@ self: super: with self; {
 
   convertdate = callPackage ../development/python-modules/convertdate { };
 
+  cookbook = callPackage ../servers/cookbook { };
+
   cookiecutter = callPackage ../development/python-modules/cookiecutter { };
 
   cookies = callPackage ../development/python-modules/cookies { };
