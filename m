From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.webscrapbook init at 1.1.0
Date: Fri, 10 Dec 2021 16:39:20 +0000
Message-ID: <150090.patch.dd42472a47ae@nixpkgs.nixlore.dev>
In-Reply-To: <150090@nixpkgs.nixlore.dev>
References: <150090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150090/commits/dd42472a47ae02f5f78d71ce60879644dabbae14
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/webscrapbook/default.nix   | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/webscrapbook/default.nix

diff --git a/pkgs/development/python-modules/webscrapbook/default.nix b/pkgs/development/python-modules/webscrapbook/default.nix
new file mode 100644
index 000000000000..5240e7a8067d
--- /dev/null
+++ b/pkgs/development/python-modules/webscrapbook/default.nix
@@ -0,0 +1,31 @@
+{ buildPythonPackage
+, flask
+, werkzeug
+, jinja2
+, lxml
+, CommonMark
+, cryptography
+, lib
+, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  name = "webscrapbook";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "danny0838";
+    repo = "PyWebScrapBook";
+    rev = version;
+    sha256 = "f43Xp8LBdGnwv5qzYS5prgbNRQS7IwkIjlqAKUzxeh4=";
+  };
+
+  propagatedBuildInputs = [ flask werkzeug jinja2 lxml CommonMark cryptography ];
+
+  meta = with lib; {
+    description = "Server backend and CLI toolkit for WebScrapBook browser extension";
+    homepage = "https://github.com/danny0838/PyWebScrapBook";
+    license = licenses.mit;
+    maintainers = with maintainers; [ milahu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee2cc85022da..a5571dc90061 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10022,6 +10022,8 @@ in {
 
   webrtcvad = callPackage ../development/python-modules/webrtcvad { };
 
+  webscrapbook = callPackage ../development/python-modules/webscrapbook { };
+
   websocket-client = callPackage ../development/python-modules/websocket-client { };
 
   websockets = callPackage ../development/python-modules/websockets { };
