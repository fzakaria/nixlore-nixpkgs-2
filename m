From: =?utf-8?q?Elizabeth_Pa=C5=BA?= <me@ehllie.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] python3Packages.timm: init at 0.6.11
Date: Mon, 10 Oct 2022 19:43:34 +0000
Message-ID: <195402.patch.939fa03080fc@nixpkgs.nixlore.dev>
In-Reply-To: <195402@nixpkgs.nixlore.dev>
References: <195402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195402/commits/939fa03080fc51c6d7886bc7c963c2eb829e19be
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/timm/default.nix           | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/timm/default.nix

diff --git a/pkgs/development/python-modules/timm/default.nix b/pkgs/development/python-modules/timm/default.nix
new file mode 100644
index 000000000000..52fa6058821c
--- /dev/null
+++ b/pkgs/development/python-modules/timm/default.nix
@@ -0,0 +1,39 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
+, pytestCheckHook
+, torch
+, torchvision
+, pyyaml
+, huggingface-hub
+, expecttest
+}: buildPythonPackage rec {
+  pname = "timm";
+  version = "0.6.11";
+  src = fetchFromGitHub {
+    owner = "rwightman";
+    repo = "pytorch-image-models";
+    rev = "v${version}";
+    hash = "sha256-wtxqK4VsBK2456UI6AXDAeCJTvylNPUc81SPL5xA6NI=";
+  };
+
+  propagatedBuildInputs = [ torch torchvision pyyaml huggingface-hub ];
+
+  # Takes a really long time to run
+  doCheck = false;
+
+  checkInputs = [ pytestCheckHook expecttest ];
+
+  meta = with lib; {
+    description = ''
+      PyTorch image models, scripts, pretrained
+      weights -- ResNet, ResNeXT, EfficientNet,
+      EfficientNetV2, NFNet, Vision Transformer,
+      MixNet, MobileNet-V3/V2, RegNet, DPN, CSPNet,
+      and more
+    '';
+    homepage = "https://github.com/rwightman/pytorch-image-models";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ehllie ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03b74498d411..b3b287ced35f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11146,6 +11146,8 @@ in {
 
   timezonefinder = callPackage ../development/python-modules/timezonefinder { };
 
+  timm = callPackage ../development/python-modules/timm { };
+
   tinycss2 = callPackage ../development/python-modules/tinycss2 { };
 
   tinycss = callPackage ../development/python-modules/tinycss { };
