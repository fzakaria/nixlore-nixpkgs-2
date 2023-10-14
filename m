From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/32] lpips
Date: Sat, 14 Oct 2023 00:13:40 +0000
Message-ID: <260968.patch.f4ff5f2dc4e3@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/f4ff5f2dc4e30b7f8de48b608954c2d40dfdd118
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lpips/default.nix          | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/lpips/default.nix

diff --git a/pkgs/development/python-modules/lpips/default.nix b/pkgs/development/python-modules/lpips/default.nix
new file mode 100644
index 000000000000..f0ebadf0df65
--- /dev/null
+++ b/pkgs/development/python-modules/lpips/default.nix
@@ -0,0 +1,29 @@
+{ buildPythonPackage
+, fetchPypi
+, numpy
+, tqdm
+, scipy
+, torch
+, torchvision
+}:
+
+buildPythonPackage rec {
+  pname = "lpips";
+  version = "0.1.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "OEYzHfbGloiuw9MApe7vbFKUNbyEYL1YIBw9YuVhiPo=";
+  };
+
+  propagatedBuildInputs =
+    [ numpy tqdm scipy torch torchvision ];
+
+  # TODO FIXME
+  doCheck = false;
+
+  meta = {
+    description = "Perceptual Similarity Metric and Dataset";
+    homepage = "https://richzhang.github.io/PerceptualSimilarity/";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 42b0b5f32fae..1d10cea8df47 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6483,6 +6483,8 @@ self: super: with self; {
 
   losant-rest = callPackage ../development/python-modules/losant-rest { };
 
+  lpips = callPackage ../development/python-modules/lpips { };
+
   lrcalc-python = callPackage ../development/python-modules/lrcalc-python { };
 
   lru-dict = callPackage ../development/python-modules/lru-dict { };
