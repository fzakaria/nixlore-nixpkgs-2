From: "Xavier Detant" <1016863+FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/26] pythonPackages.stable-ts: init at version 1.1.1b0
Date: Tue, 21 Feb 2023 17:55:02 +0000
Message-ID: <217532.patch.1b6a8754f1ef@nixpkgs.nixlore.dev>
In-Reply-To: <217532@nixpkgs.nixlore.dev>
References: <217532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217532/commits/1b6a8754f1efb9a5168d45e2ccd2f36757b27892
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stable-ts/default.nix      | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/stable-ts/default.nix

diff --git a/pkgs/development/python-modules/stable-ts/default.nix b/pkgs/development/python-modules/stable-ts/default.nix
new file mode 100644
index 000000000000..15c46acda54c
--- /dev/null
+++ b/pkgs/development/python-modules/stable-ts/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, fetchPypi
+, python
+, buildPythonPackage
+, pythonOlder
+, tqdm
+, transformers
+, torchaudio
+, more-itertools
+, ffmpeg-python
+, openai-whisper
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "stable-ts";
+  version = "1.1.1b0";
+  format = "setuptools";
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    extension = "tar.gz";
+    hash = "sha256-0smPDsZROn+L4LaxfcwO9Mx3L5Kddp6+oJDNUv+E0Gw=";
+  };
+
+  propagatedBuildInputs = [
+    tqdm
+    transformers
+    torchaudio
+    more-itertools
+    ffmpeg-python
+    openai-whisper
+    numpy
+  ];
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "stable_whisper" ];
+
+  meta = with lib; {
+    description = "Modifies and adds more robust decoding logic on top of OpenAI's Whisper to produce more accurate segment-level timestamps and obtain to word-level timestamps with extra inference";
+    homepage = "https://github.com/jianfch/stable-ts";
+    license = licenses.mit;
+    maintainers = with maintainers; [ FaustXVI ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bf6b29ebed66..aa4f1ce1cc8f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13786,6 +13786,8 @@ self: super: with self; {
 
   sslib = callPackage ../development/python-modules/sslib { };
 
+  stable-ts = callPackage ../development/python-modules/stable-ts { };
+
   stack-data = callPackage ../development/python-modules/stack-data { };
 
   stanio = callPackage ../development/python-modules/stanio { };
