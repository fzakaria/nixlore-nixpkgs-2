From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.python-louvain: init at 0.15
Date: Tue, 22 Jun 2021 18:09:56 +0000
Message-ID: <127818.patch.4be2261dbe79@nixpkgs.nixlore.dev>
In-Reply-To: <127818@nixpkgs.nixlore.dev>
References: <127818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127818/commits/4be2261dbe79bf2a6a912fb69d9cb068300faf0e
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-louvain/default.nix | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-louvain/default.nix

diff --git a/pkgs/development/python-modules/python-louvain/default.nix b/pkgs/development/python-modules/python-louvain/default.nix
new file mode 100644
index 000000000000..6d22c1fd845a
--- /dev/null
+++ b/pkgs/development/python-modules/python-louvain/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, networkx
+, numpy }:
+
+buildPythonPackage rec {
+  pname = "python-louvain";
+  version = "0.15";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-KoVu374plSpgpVOKhLt4zKGPaISoi5Ml6FoRyN1JF+s=";
+  };
+
+  propagatedBuildInputs = [ networkx numpy ];
+
+  pythonImportsCheck = [ "community" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/taynaud/python-louvain";
+    description = "Louvain Community Detection";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ erictapen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29913ff47bc0..ea55464ae3f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6933,6 +6933,8 @@ in {
 
   python-logstash = callPackage ../development/python-modules/python-logstash { };
 
+  python-louvain = callPackage ../development/python-modules/python-louvain { };
+
   python-ly = callPackage ../development/python-modules/python-ly { };
 
   python-lz4 = callPackage ../development/python-modules/python-lz4 { };
