From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.flatbencode: init at 0.2.1
Date: Fri, 07 May 2021 06:35:25 +0000
Message-ID: <121989.patch.bce0f9cebea2@nixpkgs.nixlore.dev>
In-Reply-To: <121989@nixpkgs.nixlore.dev>
References: <121989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121989/commits/bce0f9cebea27c50ef3afb3d87686dffd230c6ac
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flatbencode/default.nix    | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/flatbencode/default.nix

diff --git a/pkgs/development/python-modules/flatbencode/default.nix b/pkgs/development/python-modules/flatbencode/default.nix
new file mode 100644
index 000000000000..c2a1d68be28c
--- /dev/null
+++ b/pkgs/development/python-modules/flatbencode/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, lib, fetchFromGitHub, buildPythonPackage, hypothesis, pytestCheckHook
+, pythonOlder }:
+
+buildPythonPackage rec {
+  pname = "flatbencode";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "acatton";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1vvyh9mwzjm8il41qm3gl1bssg48n7kl0p1h4nhaq81wa7ik1znp";
+  };
+
+  checkInputs = [ pytestCheckHook hypothesis ];
+
+  disabled = pythonOlder "3.4";
+
+  meta = with lib; {
+    description =
+      "Fast, safe and non-recursive implementation of Bittorrent bencoding for Python 3";
+    homepage = "https://github.com/acatton/flatbencode";
+    license = licenses.mit;
+    maintainers = with maintainers; [ synthetica ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 18445278c1bc..c1b61e2f2146 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2477,6 +2477,8 @@ in {
 
   flask_wtf = callPackage ../development/python-modules/flask-wtf { };
 
+  flatbencode = callPackage ../development/python-modules/flatbencode { };
+
   flatbuffers = callPackage ../development/python-modules/flatbuffers {
     inherit (pkgs) flatbuffers;
   };
