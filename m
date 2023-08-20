From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.colossalai: init at 0.3.3
Date: Sun, 20 Aug 2023 02:56:33 +0000
Message-ID: <250290.patch.4f3a99627e35@nixpkgs.nixlore.dev>
In-Reply-To: <250290@nixpkgs.nixlore.dev>
References: <250290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250290/commits/4f3a99627e3578d02671d3d40c6bef23739eb6bb
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colossalai/default.nix     | 106 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/development/python-modules/colossalai/default.nix

diff --git a/pkgs/development/python-modules/colossalai/default.nix b/pkgs/development/python-modules/colossalai/default.nix
new file mode 100644
index 000000000000..19107beacae6
--- /dev/null
+++ b/pkgs/development/python-modules/colossalai/default.nix
@@ -0,0 +1,106 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, ninja
+, pythonRelaxDepsHook
+, pythonOlder
+# propagated build inputs
+, numpy
+, tqdm
+, psutil
+, packaging
+, pre-commit
+, rich
+, click
+, fabric
+, contexttimer
+, torch-bin
+, safetensors
+, einops
+# test dependencies
+, pytestCheckHook
+, torchvision
+, coverage
+, transformers
+, timm
+, torchaudio
+, openai-triton
+, sentencepiece
+, datasets
+}:
+let
+  version = "0.3.3";
+in
+buildPythonPackage {
+  pname = "colossalai";
+  inherit version;
+  format = "setuptools";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "hpcaitech";
+    repo = "ColossalAI";
+    rev = "v${version}";
+    hash = "sha256-6P9arQyZopGvX79cv6dPu/ifZbQVjd5FAXtWZliM2yA=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    substituteInPlace requirements/requirements.txt \
+      --replace "ninja" ""
+  '';
+
+
+  nativeBuildInputs = [
+    ninja
+    pythonRelaxDepsHook
+  ];
+
+  pythonRemoveDeps = [
+    "ninja"
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    tqdm
+    psutil
+    packaging
+    pre-commit
+    rich
+    click
+    fabric
+    contexttimer
+    ninja
+    torch-bin
+    safetensors
+    einops
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    # diffusers
+    # fbgemm-gpu
+    torchvision
+    coverage
+    transformers
+    timm
+    # titans
+    torchaudio
+    # torchrec
+    openai-triton
+    sentencepiece
+    # flash_attn
+    datasets
+  ];
+
+  pythonImportsCheck = [ "colossalai" ];
+
+  meta = with lib; {
+    description = "Making large AI models cheaper, faster and more accessible";
+    homepage = "https://github.com/hpcaitech/ColossalAI";
+    changelog = "https://github.com/hpcaitech/ColossalAI/releases/tag/v${version}";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ happysalada ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fabb3cbfddc5..2c1e137fa5bc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2183,6 +2183,8 @@ self: super: with self; {
 
   colorzero = callPackage ../development/python-modules/colorzero { };
 
+  colossalai = callPackage ../development/python-modules/colossalai { };
+
   colour = callPackage ../development/python-modules/colour { };
 
   colout = callPackage ../development/python-modules/colout { };
