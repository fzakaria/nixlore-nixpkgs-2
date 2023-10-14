From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/32] rouge
Date: Sat, 14 Oct 2023 00:13:57 +0000
Message-ID: <260968.patch.48f378bde28d@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/48f378bde28dc9607da08e5706f5128ed73ae278
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rouge/default.nix          | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/rouge/default.nix

diff --git a/pkgs/development/python-modules/rouge/default.nix b/pkgs/development/python-modules/rouge/default.nix
new file mode 100644
index 000000000000..655a26755b91
--- /dev/null
+++ b/pkgs/development/python-modules/rouge/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "rouge";
+  version = "1.0.1";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "pltrdy";
+    repo = "rouge";
+    rev = version;
+    hash = "sha256-Xxq0N3mwy8+O8PrHNia9RovHS74+029Z+yhT7kdkLbk=";
+  };
+
+  pythonImportsCheck = [ "rouge" ];
+
+  propagatedBuildInputs = [ six ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A full Python Implementation of the ROUGE Metric (not a wrapper)";
+    homepage = "https://github.com/pltrdy/rouge";
+    license = licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 79137a80105d..4b68bafa03a6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12472,6 +12472,8 @@ self: super: with self; {
 
   rotary-embedding-torch = callPackage ../development/python-modules/rotary-embedding-torch { };
 
+  rouge = callPackage ../development/python-modules/rouge { };
+
   rouge-score = callPackage ../development/python-modules/rouge-score { };
 
   routeros-api = callPackage ../development/python-modules/routeros-api { };
