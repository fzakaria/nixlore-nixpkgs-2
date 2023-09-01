From: "quartoxuna" <borowiak.kai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python/RESTinstance: add version 1.3.0
Date: Fri, 01 Sep 2023 09:00:29 +0000
Message-ID: <252734.patch.4d191f6e7134@nixpkgs.nixlore.dev>
In-Reply-To: <252734@nixpkgs.nixlore.dev>
References: <252734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252734/commits/4d191f6e7134eb0c0e4275b4f8bf15ce93484ea3
X-GitHub-Login: quartoxuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add python package RESTinstance in version 1.3.0 to default python
packages.
Some of the robotframework libraries are already added and the
RESTinstance module  is another part of that system.
---
 .../python-modules/restinstance/default.nix   | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/restinstance/default.nix

diff --git a/pkgs/development/python-modules/restinstance/default.nix b/pkgs/development/python-modules/restinstance/default.nix
new file mode 100644
index 0000000000000..8f04bf66afb55
--- /dev/null
+++ b/pkgs/development/python-modules/restinstance/default.nix
@@ -0,0 +1,26 @@
+{ lib, fetchFromGitHub, buildPythonPackage, jsonschema, nox }:
+
+buildPythonPackage rec {
+  pname = "RESTinstance";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "asyrjasalo";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-ed0gJy0ns+Xs7DO0P7c8Jea9qI5A+tImUEG5Xz8Q3Ng=";
+  };
+
+  nativeCheckInputs = [ jsonschema nox ];
+
+  checkPhase = ''
+    nox -s test
+  '';
+
+  meta = with lib; {
+    description = "Robot Framework library for RESTful JSON APIs";
+    homepage = "https://asyrjasalo.github.io/RESTinstance";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ asyrjasalo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6564e20ac0f74..033ff24570159 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11178,6 +11178,8 @@ self: super: with self; {
 
   restfly = callPackage ../development/python-modules/restfly { };
 
+  restinstance = callPackage ../development/python-modules/restinstance { };
+
   restrictedpython = callPackage ../development/python-modules/restrictedpython { };
 
   restructuredtext_lint = callPackage ../development/python-modules/restructuredtext_lint { };
