From: "ranfdev" <ranfdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rotary-embedding-torch: init at 0.1.5
Date: Wed, 08 Jun 2022 16:33:00 +0000
Message-ID: <176924.patch.8095797ada19@nixpkgs.nixlore.dev>
In-Reply-To: <176924@nixpkgs.nixlore.dev>
References: <176924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176924/commits/8095797ada191bef7651d2d6adda0b2cfbc5aa24
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rotary-embedding-torch/default.nix        | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/rotary-embedding-torch/default.nix

diff --git a/pkgs/development/python-modules/rotary-embedding-torch/default.nix b/pkgs/development/python-modules/rotary-embedding-torch/default.nix
new file mode 100644
index 000000000000..b5365ef85a69
--- /dev/null
+++ b/pkgs/development/python-modules/rotary-embedding-torch/default.nix
@@ -0,0 +1,21 @@
+{ python3Packages, lib }:
+
+python3Packages.buildPythonPackage rec {
+  pname = "rotary-embedding-torch";
+  version = "0.1.5";
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-OgUvFk6fQtbbxZMWHZA6MwA8uRkP3GC3GbO7MflcjPY=";
+  };
+  propagatedBuildInputs = [
+    python3Packages.pytorch-bin
+    python3Packages.einops
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/lucidrains/rotary-embedding-torch";
+    description = "Implementation of Rotary Embeddings, from the Roformer paper, in Pytorch";
+    license = licenses.mit;
+    maintainers = [ maintainers.ranfdev ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e553cf8addf..16d260b88531 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9296,6 +9296,8 @@ in {
 
   ropper = callPackage ../development/python-modules/ropper { };
 
+  rotary-embedding-torch = callPackage ../development/python-modules/rotary-embedding-torch { };
+
   routes = callPackage ../development/python-modules/routes { };
 
   rova = callPackage ../development/python-modules/rova { };
