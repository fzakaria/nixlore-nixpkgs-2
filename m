From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/32] taming-transformers-rom1504
Date: Sat, 14 Oct 2023 00:13:45 +0000
Message-ID: <260968.patch.d903aa24b7b6@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/d903aa24b7b633f12323bc7c01ed54a58fa5d86d
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../taming-transformers-rom1504/default.nix   | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/taming-transformers-rom1504/default.nix

diff --git a/pkgs/development/python-modules/taming-transformers-rom1504/default.nix b/pkgs/development/python-modules/taming-transformers-rom1504/default.nix
new file mode 100644
index 000000000000..b3383c21ea54
--- /dev/null
+++ b/pkgs/development/python-modules/taming-transformers-rom1504/default.nix
@@ -0,0 +1,29 @@
+{ buildPythonPackage
+, fetchPypi
+, numpy
+, omegaconf
+, pytorch-lightning
+, torch
+, torchvision
+, tqdm
+}:
+
+buildPythonPackage rec {
+  pname = "taming-transformers-rom1504";
+  version = "0.0.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0cicin81lr1py2wnrw0amnpkdcksk3h7csgf6r1fxk4a230mzzkk";
+  };
+
+  propagatedBuildInputs =
+    [ torch torchvision numpy tqdm omegaconf pytorch-lightning ];
+
+  # TODO FIXME
+  doCheck = false;
+
+  meta = {
+    description = "Taming Transformers for High-Resolution Image Synthesis";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d53585523f83..f85f7d449e56 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13711,6 +13711,8 @@ self: super: with self; {
 
   takethetime = callPackage ../development/python-modules/takethetime { };
 
+  taming-transformers-rom1504 = callPackage ../development/python-modules/taming-transformers-rom1504 { };
+
   tank-utility = callPackage ../development/python-modules/tank-utility { };
 
   tappy = callPackage ../development/python-modules/tappy { };
