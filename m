From: "Jiajie Chen" <c@jia.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.lightning-utilities: init at 0.3.0
Date: Tue, 01 Nov 2022 13:10:21 +0000
Message-ID: <198943.patch.9404a9bfc706@nixpkgs.nixlore.dev>
In-Reply-To: <198943@nixpkgs.nixlore.dev>
References: <198943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198943/commits/9404a9bfc706da49219af03ecdb0faba80ddeabe
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lightning-utilities/default.nix           | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/lightning-utilities/default.nix

diff --git a/pkgs/development/python-modules/lightning-utilities/default.nix b/pkgs/development/python-modules/lightning-utilities/default.nix
new file mode 100644
index 000000000000..ac7ac802aeee
--- /dev/null
+++ b/pkgs/development/python-modules/lightning-utilities/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, fire
+}:
+
+buildPythonPackage rec {
+  pname = "lightning-utilities";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "Lightning-AI";
+    repo = "utilities";
+    rev = "v${version}";
+    hash = "sha256-SL27X4pykHfTFub6Lu2imZ34T8syfaRfRhfFKUaeIy8=";
+  };
+
+  propagatedBuildInputs = [
+    fire
+  ];
+
+  pythonImportsCheck = [ "lightning_utilities" ];
+
+  meta = with lib; {
+    description = "Common Python utilities and GitHub Actions in Lightning Ecosystem";
+    homepage = "https://pytorch-lightning.readthedocs.io";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jiegec ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 112bd45d1b6d..2819a3a338ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5259,6 +5259,8 @@ self: super: with self; {
 
   lightning = callPackage ../development/python-modules/lightning { };
 
+  lightning-utilities = callPackage ../development/python-modules/lightning-utilities { };
+
   lightparam = callPackage ../development/python-modules/lightparam { };
 
   lightwave = callPackage ../development/python-modules/lightwave { };
