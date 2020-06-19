From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] tts: init at unstable-2020-06-11
Date: Fri, 19 Jun 2020 07:41:56 +0000
Message-ID: <91083.patch.36313cb743e6@nixpkgs.nixlore.dev>
In-Reply-To: <91083@nixpkgs.nixlore.dev>
References: <91083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91083/commits/36313cb743e68d02ae296c68d5530d6ca8c453da
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tts/default.nix            | 46 +++++++++++++++++++
 .../python-modules/tts/loosen-deps.patch      | 41 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 91 insertions(+)
 create mode 100644 pkgs/development/python-modules/tts/default.nix
 create mode 100644 pkgs/development/python-modules/tts/loosen-deps.patch

diff --git a/pkgs/development/python-modules/tts/default.nix b/pkgs/development/python-modules/tts/default.nix
new file mode 100644
index 000000000000..37189d5a564a
--- /dev/null
+++ b/pkgs/development/python-modules/tts/default.nix
@@ -0,0 +1,46 @@
+{ lib, pkgs, buildPythonPackage, python3Packages, fetchFromGitHub }:
+
+buildPythonPackage rec {
+  pname = "tts";
+  version = "unstable-2020-06-11";
+
+  src = fetchFromGitHub {
+    owner = "mozilla";
+    repo = "TTS";
+    rev = "7e799d58d6b8e7c56967c54f6f45c7b3d599a660";
+    sha256 = "1xxi5n4j7xdxqmahf4vr287bblbr00dbpxmhmqg2rm1vxb9zq54r";
+  };
+
+  patches = [
+    ./loosen-deps.patch
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    matplotlib
+    scipy
+    pytorch
+    flask
+    attrdict
+    bokeh
+    soundfile
+    tqdm
+    librosa
+    unidecode
+  ] ++ (with pkgs; [ 
+    phonemizer
+    tensorboardx
+  ]);
+
+  preBuild = ''
+    export HOME=$TMPDIR
+  '';
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/mozilla/TTS";
+    description = "Deep learning for Text to Speech";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/development/python-modules/tts/loosen-deps.patch b/pkgs/development/python-modules/tts/loosen-deps.patch
new file mode 100644
index 000000000000..068a7ceda97f
--- /dev/null
+++ b/pkgs/development/python-modules/tts/loosen-deps.patch
@@ -0,0 +1,41 @@
+diff --git a/requirements.txt b/requirements.txt
+index 862cb22..403b702 100644
+--- a/requirements.txt
++++ b/requirements.txt
+@@ -11,4 +11,4 @@ scipy
+ tqdm
+ soundfile
+ phonemizer
+-bokeh==1.4.0
++bokeh
+diff --git a/setup.py b/setup.py
+index a784056..ae238b4 100644
+--- a/setup.py
++++ b/setup.py
+@@ -94,8 +94,8 @@ setup(
+         "scipy>=0.19.0",
+         "torch>=1.5",
+         "numpy>=1.16.0",
+-        "librosa==0.6.2",
+-        "unidecode==0.4.20",
++        "librosa>=0.6.2",
++        "unidecode>=0.4.20",
+         "attrdict",
+         "tensorboardX",
+         "matplotlib",
+@@ -103,11 +103,14 @@ setup(
+         "flask",
+         # "lws",
+         "tqdm",
+-        "bokeh==1.4.0",
++        "bokeh",
+         "soundfile",
+         "phonemizer @ https://github.com/bootphon/phonemizer/tarball/master",
+     ],
+     dependency_links=[
+         "http://github.com/bootphon/phonemizer/tarball/master#egg=phonemizer-1.0.1"
++    ],
++    scripts = [
++        'server/server.py'
+     ]
+ )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 085177a3fc32..b61edeb0e7de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24240,6 +24240,8 @@ in
 
   tremulous = callPackage ../games/tremulous { };
 
+  tts = with python3.pkgs; toPythonApplication tts;
+
   tuxpaint = callPackage ../games/tuxpaint { };
 
   tuxtype = callPackage ../games/tuxtype { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c852e39bdb4..db4f771cb925 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5994,6 +5994,8 @@ in {
 
   transaction = callPackage ../development/python-modules/transaction { };
 
+  tts = callPackage ../development/python-modules/tts { };
+
   TurboCheetah = callPackage ../development/python-modules/TurboCheetah { };
 
   tweepy = callPackage ../development/python-modules/tweepy { };
