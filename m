From: "EuAndreh" <eu@euandre.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.mdpo: init at 0.3.5
Date: Tue, 03 Nov 2020 21:15:10 +0000
Message-ID: <102668.patch.536cb7e40563@nixpkgs.nixlore.dev>
In-Reply-To: <102668@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668/commits/536cb7e40563b005446b57d0f07138664fb401f8
X-GitHub-Login: EuAndreh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mdpo/default.nix           | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/mdpo/default.nix

diff --git a/pkgs/development/python-modules/mdpo/default.nix b/pkgs/development/python-modules/mdpo/default.nix
new file mode 100644
index 000000000000..70d0ef8e6236
--- /dev/null
+++ b/pkgs/development/python-modules/mdpo/default.nix
@@ -0,0 +1,31 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, polib
+, pymd4c
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "mdpo";
+  version = "0.3.5";
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0d5w759k0a8kfyclxdvfihlbmk19vp81w1mh9fc3nx13wcc64581";
+  };
+
+  propagatedBuildInputs = [ polib pymd4c ];
+
+  # package does not contain any tests
+  doCheck = false;
+  pythonImportsCheck = [ "mdpo" ];
+
+  meta = with stdenv.lib; {
+    description = "Markdown file translation utilities using pofiles";
+    homepage = "https://github.com/mondeja/mdpo";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ euandreh ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87ab29eac793..4840bcf075ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2474,6 +2474,8 @@ in
 
   maxcso = callPackage ../tools/archivers/maxcso {};
 
+  mdpo = with python3Packages; toPythonApplication mdpo;
+
   medusa = callPackage ../tools/security/medusa { };
 
   megasync = libsForQt515.callPackage ../applications/misc/megasync { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2615bbc87706..1109022ed66a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3917,6 +3917,8 @@ in {
 
   MDP = callPackage ../development/python-modules/mdp { };
 
+  mdpo = callPackage ../development/python-modules/mdpo { };
+
   measurement = callPackage ../development/python-modules/measurement { };
 
   mecab-python3 = callPackage ../development/python-modules/mecab-python3 { };
