From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.jupyter-server-proxy: init at 1.5.3
Date: Wed, 27 Jan 2021 02:00:41 +0000
Message-ID: <110907.patch.f27edf057845@nixpkgs.nixlore.dev>
In-Reply-To: <110907@nixpkgs.nixlore.dev>
References: <110907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110907/commits/f27edf057845afa2569cf4025276ff0a6af6be49
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jupyter-server-proxy/default.nix          | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyter-server-proxy/default.nix

diff --git a/pkgs/development/python-modules/jupyter-server-proxy/default.nix b/pkgs/development/python-modules/jupyter-server-proxy/default.nix
new file mode 100644
index 000000000000..cbac039f5542
--- /dev/null
+++ b/pkgs/development/python-modules/jupyter-server-proxy/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, notebook
+, simpervisor
+, aiohttp
+, pytest
+, pytest-asyncio
+, isPy27
+}:
+
+buildPythonPackage rec {
+  pname = "jupyter-server-proxy";
+  version = "1.5.3";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "jupyterhub";
+    repo = "jupyter-server-proxy";
+    rev = "v${version}";
+    sha256 = "140mlzcnhadxrnhfwf7glx9cgzrcsbs1gmcsks62a8dpdns89spd";
+  };
+
+  propagatedBuildInputs = [
+    notebook
+    simpervisor
+    aiohttp
+  ];
+
+  checkInputs = [
+    pytest
+    pytest-asyncio
+  ];
+
+  # tests require network
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Jupyter server extension to supervise and proxy web services";
+    homepage = https://github.com/jupyterhub/jupyter-server-proxy;
+    license = licenses.bsd3;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 326b4460ec12..d9012cbc884f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3384,6 +3384,8 @@ in {
 
   jupyter-c-kernel = callPackage ../development/python-modules/jupyter-c-kernel { };
 
+  jupyter-server-proxy = callPackage ../development/python-modules/jupyter-server-proxy { };
+
   jupyter_client = if isPy3k then
     callPackage ../development/python-modules/jupyter_client { }
   else
