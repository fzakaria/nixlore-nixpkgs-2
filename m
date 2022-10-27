From: "Daniel Baker" <daniel.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mdformat-gfm: init at 0.3.5
Date: Thu, 27 Oct 2022 17:47:20 +0000
Message-ID: <198095.patch.056a217f0818@nixpkgs.nixlore.dev>
In-Reply-To: <198095@nixpkgs.nixlore.dev>
References: <198095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198095/commits/056a217f08182464dc85142392b7b8c48df725af
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mdformat-gfm/default.nix   | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/mdformat-gfm/default.nix

diff --git a/pkgs/development/python-modules/mdformat-gfm/default.nix b/pkgs/development/python-modules/mdformat-gfm/default.nix
new file mode 100644
index 000000000000..53aa018bd043
--- /dev/null
+++ b/pkgs/development/python-modules/mdformat-gfm/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, poetry-core
+, linkify-it-py
+, markdown-it-py
+, mdformat
+, mdformat-tables
+, mdit-py-plugins
+, pytest
+, pytest-randomly
+}:
+
+buildPythonPackage rec {
+  pname = "mdformat-gfm";
+  version = "0.3.5";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "hukkin";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-7sIa50jCN+M36Y0C05QaAL+TVwLzKxJ0gzpZI1YQFxg=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "linkify" "linkify-it-py"
+  '';
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    linkify-it-py
+    markdown-it-py
+    mdformat
+    mdformat-tables
+    mdit-py-plugins
+  ];
+
+  checkInputs = [
+    pytest
+    pytest-randomly
+  ];
+
+  checkPhase = "pytest";
+
+  meta = with lib; {
+    description = "An mdformat plugin for GitHub Flavored Markdown compatibility";
+    homepage = "https://github.com/hukkin/mdformat-gfm";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ djacu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 529d9d53c7ff..51145b2faf16 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5700,6 +5700,8 @@ in {
 
   mdformat = callPackage ../development/python-modules/mdformat { };
 
+  mdformat-gfm = callPackage ../development/python-modules/mdformat-gfm { };
+
   mdformat-tables = callPackage ../development/python-modules/mdformat-tables { };
 
   mdit-py-plugins = callPackage ../development/python-modules/mdit-py-plugins { };
