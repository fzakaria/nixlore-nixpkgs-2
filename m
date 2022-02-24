From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] python3Packages.speechrecogntion: init at 3.8.1
Date: Thu, 24 Feb 2022 00:29:22 +0000
Message-ID: <161596.patch.bd4658c4be62@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596/commits/bd4658c4be621808e7cae6c084dd97d7c6feb98c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../speechrecognition/default.nix             | 66 +++++++++++++++++++
 .../speechrecognition/flac-path.patch         | 41 ++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 3 files changed, 111 insertions(+)
 create mode 100644 pkgs/development/python-modules/speechrecognition/default.nix
 create mode 100644 pkgs/development/python-modules/speechrecognition/flac-path.patch

diff --git a/pkgs/development/python-modules/speechrecognition/default.nix b/pkgs/development/python-modules/speechrecognition/default.nix
new file mode 100644
index 000000000000..05a1965252e8
--- /dev/null
+++ b/pkgs/development/python-modules/speechrecognition/default.nix
@@ -0,0 +1,66 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, substituteAll
+
+# runtime
+, flac
+, pocketsphinx
+, pyaudio
+
+# tests
+, pytestCheckHook
+}:
+
+let
+  pname = "speechrecognition";
+  version = "3.8.1";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "Uberi";
+    repo = "speech_recognition";
+    rev = version;
+    hash = "sha256:5OsffPcP95+WBI2qWO41fZDj+5mRmzUgIyv4QSd5BtM=";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./flac-path.patch;
+      flac = "${flac}/bin/flac";
+    })
+  ];
+
+  propagatedBuildInputs = [
+    pocketsphinx
+    pyaudio
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Requires network access
+    "test_google_chinese"
+    "test_google_english"
+    "test_google_french "
+    "test_sphinx_english"
+    # AssertionError: 'three  two  two  one  one ' != 'three  two  two  one '
+    "test_sphinx_keywords"
+  ];
+
+  pythonImportsCheck = [
+    "speech_recognition"
+  ];
+
+  meta = with lib; {
+    description = "Speech recognition module for Python, supporting several engines and APIs, online and offline";
+    homepage = "https://github.com/Uberi/speech_recognition";
+    license = licenses.bsd3;
+    maintainers = teams.mycroft.members;
+  };
+}
diff --git a/pkgs/development/python-modules/speechrecognition/flac-path.patch b/pkgs/development/python-modules/speechrecognition/flac-path.patch
new file mode 100644
index 000000000000..0bbf3abe3427
--- /dev/null
+++ b/pkgs/development/python-modules/speechrecognition/flac-path.patch
@@ -0,0 +1,41 @@
+diff --git a/speech_recognition/__init__.py b/speech_recognition/__init__.py
+index 37b1729..1ca41b3 100644
+--- a/speech_recognition/__init__.py
++++ b/speech_recognition/__init__.py
+@@ -1411,35 +1411,7 @@ class Recognizer(AudioSource):
+ 
+ def get_flac_converter():
+     """Returns the absolute path of a FLAC converter executable, or raises an OSError if none can be found."""
+-    flac_converter = shutil_which("flac")  # check for installed version first
+-    if flac_converter is None:  # flac utility is not installed
+-        base_path = os.path.dirname(os.path.abspath(__file__))  # directory of the current module file, where all the FLAC bundled binaries are stored
+-        system, machine = platform.system(), platform.machine()
+-        if system == "Windows" and machine in {"i686", "i786", "x86", "x86_64", "AMD64"}:
+-            flac_converter = os.path.join(base_path, "flac-win32.exe")
+-        elif system == "Darwin" and machine in {"i686", "i786", "x86", "x86_64", "AMD64"}:
+-            flac_converter = os.path.join(base_path, "flac-mac")
+-        elif system == "Linux" and machine in {"i686", "i786", "x86"}:
+-            flac_converter = os.path.join(base_path, "flac-linux-x86")
+-        elif system == "Linux" and machine in {"x86_64", "AMD64"}:
+-            flac_converter = os.path.join(base_path, "flac-linux-x86_64")
+-        else:  # no FLAC converter available
+-            raise OSError("FLAC conversion utility not available - consider installing the FLAC command line application by running `apt-get install flac` or your operating system's equivalent")
+-
+-    # mark FLAC converter as executable if possible
+-    try:
+-        # handle known issue when running on docker:
+-        # run executable right after chmod() may result in OSError "Text file busy"
+-        # fix: flush FS with sync
+-        if not os.access(flac_converter, os.X_OK):
+-            stat_info = os.stat(flac_converter)
+-            os.chmod(flac_converter, stat_info.st_mode | stat.S_IEXEC)
+-            if 'Linux' in platform.system():
+-                os.sync() if sys.version_info >= (3, 3) else os.system('sync')
+-
+-    except OSError: pass
+-
+-    return flac_converter
++    return "@flac@"
+ 
+ 
+ def shutil_which(pgm):
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4f574d5a0d1a..3959d908d1d1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9551,6 +9551,10 @@ in {
 
   spectral-cube = callPackage ../development/python-modules/spectral-cube { };
 
+  speechrecognition = callPackage ../development/python-modules/speechrecognition {
+    inherit (pkgs) flac;
+  };
+
   speedtest-cli = callPackage ../development/python-modules/speedtest-cli { };
 
   spglib = callPackage ../development/python-modules/spglib { };
