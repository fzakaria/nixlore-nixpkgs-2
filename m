From: "Grace Dinh" <git@contact.dinh.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] odmpy: init at 0.8.0
Date: Thu, 10 Aug 2023 00:48:12 +0000
Message-ID: <248245.patch.fdefba1ff809@nixpkgs.nixlore.dev>
In-Reply-To: <248245@nixpkgs.nixlore.dev>
References: <248245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248245/commits/fdefba1ff809be58e070bb9ec78f2553c749d9ea
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/odmpy/default.nix | 46 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/tools/misc/odmpy/default.nix

diff --git a/pkgs/tools/misc/odmpy/default.nix b/pkgs/tools/misc/odmpy/default.nix
new file mode 100644
index 000000000000..f13d5dba8342
--- /dev/null
+++ b/pkgs/tools/misc/odmpy/default.nix
@@ -0,0 +1,46 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, python3Packages
+# ffmpeg enables adding chapter metadata and merging multipart files
+, enableFfmpeg ? true
+, ffmpeg
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "odmpy";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "ping";
+    repo = pname;
+    rev = version;
+    hash = "sha256-h0vt4A4c+oV0JBgnBAX6I52Fr+B+rGEjlXTiwKAG+Qo=";
+  };
+
+  buildInputs = lib.optional enableFfmpeg ffmpeg;
+
+  makeWrapperArgs = lib.optionalString enableFfmpeg
+    ''--prefix PATH : "${lib.makeBinPath [ ffmpeg ] }"'' ;
+
+  propagatedBuildInputs = with python3Packages; [
+    requests
+    eyeD3
+    mutagen
+    termcolor
+    tqdm
+    beautifulsoup4
+    lxml
+    iso639-lang
+  ];
+
+  # pytests try some downloads; will fail in build sandbox
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/ping/odmpy";
+    description = "A simple command line manager for OverDrive/Libby loans";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ gdinh ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e26435ed865e..cdcd2023a699 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1693,6 +1693,8 @@ with pkgs;
 
   nominatim = callPackage ../servers/nominatim { };
 
+  odmpy = python3Packages.callPackage ../tools/misc/odmpy { };
+
   ocs-url = libsForQt5.callPackage ../tools/misc/ocs-url { };
 
   openbugs = pkgsi686Linux.callPackage ../applications/science/machine-learning/openbugs { };
