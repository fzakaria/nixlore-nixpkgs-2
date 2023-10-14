From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/32] blip
Date: Sat, 14 Oct 2023 00:13:30 +0000
Message-ID: <260968.patch.1b14a4ccfdeb@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/1b14a4ccfdeb2a9b1ad6df08035d0f4d0b00147f
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/blip/default.nix           | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/blip/default.nix

diff --git a/pkgs/development/python-modules/blip/default.nix b/pkgs/development/python-modules/blip/default.nix
new file mode 100644
index 000000000000..fc4a496cce92
--- /dev/null
+++ b/pkgs/development/python-modules/blip/default.nix
@@ -0,0 +1,47 @@
+{ stdenv
+, fetchFromGitHub
+, timm
+, transformers
+, fairscale
+}:
+
+stdenv.mkDerivation {
+  pname = "blip";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "salesforce";
+    repo = "BLIP";
+    rev = "48211a1594f1321b00f14c9f7a5b4813144b2fb9";
+    sha256 = "sha256-0IO+3M/Gy4VrNBFYYgZB2CzWhT3PTGBXNKPad61px5k=";
+  };
+
+
+  buildPhase = ''
+    mkdir -p $out/lib/python3.10/site-packages
+    cp -R ./ $out/lib/python3.10/site-packages/blip/
+  '';
+
+  dontInstall = true;
+
+  propagatedBuildInputs = [
+    timm
+    transformers
+    fairscale
+    #pycocoevalcap
+  ];
+
+  # pythonImportsCheck = [
+  #  "blip"
+  #];
+
+  # TODO FIXME
+  doCheck = false;
+
+  meta = {
+    description =
+      "Bootstrapping Language-Image Pre-training for Unified Vision-Language Understanding and Generation";
+    homepage = "https://github.com/salesforce/BLIP";
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b4b09157fc2a..cd234d09f48c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1506,6 +1506,8 @@ self: super: with self; {
 
   blinkstick = callPackage ../development/python-modules/blinkstick { };
 
+  blip = callPackage ../development/python-modules/blip { };
+
   blis = callPackage ../development/python-modules/blis { };
 
   blobfile = callPackage ../development/python-modules/blobfile { };
