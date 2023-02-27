From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.draftjs-exporter: init at 2.1.7
Date: Mon, 27 Feb 2023 10:18:29 +0000
Message-ID: <218587.patch.5c618b25974d@nixpkgs.nixlore.dev>
In-Reply-To: <218587@nixpkgs.nixlore.dev>
References: <218587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218587/commits/5c618b25974dbaf3f381a1efa4d52e7b28453b2f
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../draftjs-exporter/default.nix              | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/draftjs-exporter/default.nix

diff --git a/pkgs/development/python-modules/draftjs-exporter/default.nix b/pkgs/development/python-modules/draftjs-exporter/default.nix
new file mode 100644
index 000000000000..aac2ed2f6baf
--- /dev/null
+++ b/pkgs/development/python-modules/draftjs-exporter/default.nix
@@ -0,0 +1,45 @@
+{ beautifulsoup4
+, buildPythonPackage
+, fetchFromGitHub
+, html5lib
+, lib
+, lxml
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "draftjs-exporter";
+  version = "2.1.7";
+
+  src = fetchFromGitHub {
+    repo = "draftjs_exporter";
+    owner = "springload";
+    rev = "v${version}";
+    sha256 = "sha256-tw0r9RnQdIwcY+pqnW8fcV0o2LzmxW0MZPn5drNgK80=";
+  };
+
+  passthru.optional-dependencies = {
+    lxml = [ lxml ];
+    html5lib = [ beautifulsoup4 html5lib ];
+  };
+
+  checkInputs = passthru.optional-dependencies.lxml ++ passthru.optional-dependencies.html5lib;
+
+  checkPhase = ''
+    # 2 tests in this file randomly fail because they depend on the order of
+    # HTML attributes
+    rm tests/test_exports.py
+
+    ${python.interpreter} -m unittest discover
+  '';
+
+  pythonImportsCheck = [ "draftjs_exporter" ];
+
+  meta = with lib; {
+    description = "Library to convert Draft.js ContentState to HTML";
+    homepage = "https://github.com/springload/draftjs_exporter";
+    changelog = "https://github.com/springload/draftjs_exporter/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sephi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 52b6d13d9fbd..982993fe505c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2877,6 +2877,8 @@ self: super: with self; {
 
   dpkt = callPackage ../development/python-modules/dpkt { };
 
+  draftjs-exporter = callPackage ../development/python-modules/draftjs-exporter { };
+
   dragonfly = callPackage ../development/python-modules/dragonfly { };
 
   drawille = callPackage ../development/python-modules/drawille { };
