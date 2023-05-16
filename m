From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python310Packages.clip-anytorch: init at 2.5.2
Date: Tue, 16 May 2023 13:50:29 +0000
Message-ID: <232238.patch.1b28a9b9b886@nixpkgs.nixlore.dev>
In-Reply-To: <232238@nixpkgs.nixlore.dev>
References: <232238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232238/commits/1b28a9b9b886f008cae25783bf5fb6f005e6d99c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clip-anytorch/default.nix  | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/clip-anytorch/default.nix

diff --git a/pkgs/development/python-modules/clip-anytorch/default.nix b/pkgs/development/python-modules/clip-anytorch/default.nix
new file mode 100644
index 000000000000..b689d5708d5f
--- /dev/null
+++ b/pkgs/development/python-modules/clip-anytorch/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+# dependencies
+, ftfy
+, regex
+, tqdm
+, torch
+, torchvision
+
+# tests
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "clip-anytorch";
+  version = "2.5.2";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "rom1504";
+    repo = "CLIP";
+    rev = version;
+    hash = "sha256-EqVkpMQHawoCFHNupf49NrvLdGCq35wnYBpdP81Ztd4=";
+  };
+
+  propagatedBuildInputs = [
+    ftfy
+    regex
+    tqdm
+    torch
+    torchvision
+  ];
+
+  pythonImportsCheck = [
+    "clip"
+  ];
+
+  # all tests require network access
+  doCheck = false;
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  meta = with lib; {
+    description = "Contrastive Language-Image Pretraining";
+    homepage = "https://github.com/rom1504/CLIP";
+    license = licenses.mit;
+    maintainers = teams.tts.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fc37a0252fb2..315383a90ed8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1843,6 +1843,8 @@ self: super: with self; {
 
   clip = callPackage ../development/python-modules/clip { };
 
+  clip-anytorch = callPackage ../development/python-modules/clip-anytorch { };
+
   cock = callPackage ../development/python-modules/cock { };
 
   click = callPackage ../development/python-modules/click { };
