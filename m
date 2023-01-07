From: "ruggero.dalo" <arguggi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] auditok: init at 0.2.0
Date: Sat, 07 Jan 2023 08:08:51 +0000
Message-ID: <209430.patch.b56a886ad598@nixpkgs.nixlore.dev>
In-Reply-To: <209430@nixpkgs.nixlore.dev>
References: <209430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209430/commits/b56a886ad598f0263c52a92df4464c6c72580df7
X-GitHub-Login: Arguggi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/auditok/default.nix        | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/auditok/default.nix

diff --git a/pkgs/development/python-modules/auditok/default.nix b/pkgs/development/python-modules/auditok/default.nix
new file mode 100644
index 000000000000..3026426516f7
--- /dev/null
+++ b/pkgs/development/python-modules/auditok/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, matplotlib
+, numpy
+, pyaudio
+, pydub
+, tqdm
+}:
+
+buildPythonPackage rec {
+  pname = "auditok";
+  version = "0.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-RsUS4oey4T30gZd0FmrzKyNtdUr75rDchygbIz5a5og=";
+  };
+
+  propagatedBuildInputs = [ matplotlib numpy pyaudio pydub tqdm ];
+
+  meta = with lib; {
+    description =
+      "Audio Activity Detection tool that can process online data as well as audio files";
+    homepage = "https://github.com/amsehili/auditok/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ arguggi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cdb5b38c7b6c..8bd4f37387a1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -752,6 +752,8 @@ self: super: with self; {
     inherit (pkgs.darwin.apple_sdk.frameworks) AudioToolbox AudioUnit CoreServices;
   };
 
+  auditok = callPackage ../development/python-modules/auditok { };
+
   augeas = callPackage ../development/python-modules/augeas {
     inherit (pkgs) augeas;
   };
