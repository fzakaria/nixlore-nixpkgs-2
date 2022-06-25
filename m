From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jinja2-cli: init at 0.8.2
Date: Sat, 25 Jun 2022 01:19:32 +0000
Message-ID: <178911.patch.dbb80c6a8edc@nixpkgs.nixlore.dev>
In-Reply-To: <178911@nixpkgs.nixlore.dev>
References: <178911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178911/commits/dbb80c6a8edc54af5b68d622cdf982fdca18d6e8
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/jinja2-cli/default.nix | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/tools/jinja2-cli/default.nix

diff --git a/pkgs/development/tools/jinja2-cli/default.nix b/pkgs/development/tools/jinja2-cli/default.nix
new file mode 100644
index 000000000000..d15e5aecbb52
--- /dev/null
+++ b/pkgs/development/tools/jinja2-cli/default.nix
@@ -0,0 +1,28 @@
+{ fetchFromGitHub, lib, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "jinja2-cli";
+  version = "0.8.2";
+  format = "setuptools";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-oWuxRUEREo4gb1aMlZOM3vW1oTmSk3j3K7jPYXnhjlA=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    jinja2
+    pyyaml
+    toml
+    xmltodict
+  ];
+
+  doCheck = false; # no tests on PyPi
+
+  meta = with lib; {
+    description = "CLI for Jinja2";
+    homepage = "https://github.com/mattrobenolt/jinja2-cli";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09faa28ac730..6b708b353dab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15620,6 +15620,8 @@ with pkgs;
     jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
   };
 
+  jinja2-cli = callPackage ../development/tools/jinja2-cli { };
+
   flex_2_5_35 = callPackage ../development/tools/parsing/flex/2.5.35.nix { };
   flex = callPackage ../development/tools/parsing/flex { };
 
