From: "Charles Baynham" <c.baynham@imperial.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sipyco: init at 1.4
Date: Sun, 23 Apr 2023 20:25:23 +0000
Message-ID: <227876.patch.6fc212ee7904@nixpkgs.nixlore.dev>
In-Reply-To: <227876@nixpkgs.nixlore.dev>
References: <227876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227876/commits/6fc212ee790400e2eb035562667f0db942150656
X-GitHub-Login: charlesbaynham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sipyco/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/sipyco/default.nix

diff --git a/pkgs/development/python-modules/sipyco/default.nix b/pkgs/development/python-modules/sipyco/default.nix
new file mode 100644
index 000000000000..a44977c06279
--- /dev/null
+++ b/pkgs/development/python-modules/sipyco/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, pytestCheckHook
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "sipyco";
+  version = "1.4";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "m-labs";
+    repo = "sipyco";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-sEYWtp11piUIa8YyuTOdFIIJ2GfcrUb+HEzPVKr4hW8=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "sipyco"
+  ];
+
+  meta = with lib; {
+    description = "Simple Python Communications - used by the ARTIQ experimental control package";
+    homepage = "https://github.com/m-labs/sipyco";
+    changelog = "https://github.com/m-labs/sipyco/releases/tag/v${version}";
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ charlesbaynham ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f6af5c709edb..0e9047eb3c3f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10892,6 +10892,8 @@ self: super: with self; {
 
   sip_4 = callPackage ../development/python-modules/sip/4.x.nix { };
 
+  sipyco = callPackage ../development/python-modules/sipyco { };
+
   siuba = callPackage ../development/python-modules/siuba { };
 
   six = callPackage ../development/python-modules/six { };
