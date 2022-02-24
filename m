From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] mycroft.core: init at 21.2.2
Date: Thu, 24 Feb 2022 00:29:34 +0000
Message-ID: <161596.patch.2a7db7991f19@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596/commits/2a7db7991f191163506f165570670ec41432ea92
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mycroft/core.nix    | 152 +++++++++++++++++++++++++++++++
 pkgs/servers/mycroft/default.nix |   4 +
 pkgs/top-level/all-packages.nix  |   2 +
 3 files changed, 158 insertions(+)
 create mode 100644 pkgs/servers/mycroft/core.nix
 create mode 100644 pkgs/servers/mycroft/default.nix

diff --git a/pkgs/servers/mycroft/core.nix b/pkgs/servers/mycroft/core.nix
new file mode 100644
index 000000000000..90d334045084
--- /dev/null
+++ b/pkgs/servers/mycroft/core.nix
@@ -0,0 +1,152 @@
+{ lib
+, fetchFromGitHub
+
+# runtime
+, python3
+
+}:
+
+let
+  pname = "mycroft-core";
+  version = "21.2.2";
+
+  python = python3.override {
+    packageOverrides = self: super: {
+      msm = super.msm.overridePythonAttrs (oldAttrs: rec {
+        version = "0.8.9";
+        src = fetchFromGitHub {
+          owner = "MycroftAI";
+          repo = "mycroft-skills-manager";
+          rev = "release/v${version}";
+          hash = "sha256-u6ueeRuJOu5fETlJDLCBACnYlbSsd9L1U32PK2YLw80=";
+        };
+      });
+
+      websocket-client = super.websocket-client.overridePythonAttrs (oldAttrs: rec {
+        version = "1.2.3";
+        src = oldAttrs.src.override {
+          inherit version;
+          sha256 = "sha256-ExWBbArMUImX6zrgO50/9hnJ0S1UTJqbVTcEscxPavU=";
+        };
+      });
+    };
+  };
+in
+python.pkgs.buildPythonApplication {
+  inherit pname version;
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "MycroftAI";
+    repo = pname;
+    rev = "release/v${version}";
+    hash = "sha256-SCz4rQYTHB1wKeQnJwjmc/jJr/aOWB73tjBqCHjfIAs=";
+  };
+
+  postPatch = let
+    relaxedConstraints = [
+      "adapt-parser"
+      "fann2"
+      "fasteners"
+      "inflection"
+      "mycroft-messagebus-client"
+      "padaos"
+      "padatious"
+      "pillow"
+      "pocketsphinx"
+      "precise-runner"
+      "psutil"
+      "pyee"
+      "pyserial"
+      "python-dateutil"
+      "pyxdg"
+      "PyYAML"
+      "requests"
+      "requests-futures"
+      "websocket-client"
+    ];
+  in ''
+    sed -r -i \
+      ${lib.concatStringsSep "\n" (map (package:
+        ''-e 's@${package}[<>~=]+.*@${package}@g' \''
+      ) relaxedConstraints)}
+    requirements/requirements.txt
+  '';
+
+  propagatedBuildInputs = with python.pkgs; [
+    adapt-parser
+    fann2
+    fasteners
+    gtts
+    inflection
+    lingua-franca
+    msk
+    msm
+    mycroft-messagebus-client
+    padaos
+    padatious
+    petact
+    pillow
+    pocketsphinx
+    precise-runner
+    psutil
+    pyaudio
+    PyChromecast
+    pyee
+    pyserial
+    python-dateutil
+    python-vlc
+    pyxdg
+    pyyaml
+    requests
+    requests-futures
+    speechrecognition
+    tornado
+    websocket-client
+  ];
+
+  preCheck = ''
+    # creates paths according to xdg spec
+    export HOME=$TMPDIR
+  '';
+
+  checkInputs = with python.pkgs; [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    # AssertionError: 'ZZZZZZZZZ' != 'HH EY . M AY K R AO F T'
+    # https://github.com/MycroftAI/mycroft-core/issues/2574
+    "--deselect test/unittests/client/test_hotword_factory.py::PocketSphinxTest::testInvalid"
+
+    # AssertionError: 'hey victoria' != 'hey mycroft'
+    # https://github.com/MycroftAI/mycroft-core/issues/2574
+    "--deselect test/unittests/client/test_local_recognizer.py::LocalRecognizerInitTest::testListenerConfig"
+
+    # Requires network access
+    "--deselect test/unittests/util/test_network_utils.py::TestNetworkConnected::test_default_config_succeeds"
+    "--deselect test/unittests/util/test_network_utils.py::TestNetworkFailure::test_secondary_dns_succeeds"
+
+    # Expects zoneinfo in /usr/share/zoneinfo
+    "--deselect test/unittests/util/test_time.py::TestTimeFuncs::test_default_timezone"
+    "--deselect test/unittests/util/test_time.py::TestTimeFuncs::test_now_local"
+  ];
+
+  disabledTests = [
+    # mycroft.api.InternetDown
+    "test_is_paired_error_remote"
+  ];
+
+  disabledTestPaths = [
+    # breaks the tests by deleting /build/source
+    "test/unittests/util/test_file_utils.py"
+  ];
+
+  meta = with lib; {
+    description = "Mycroft Core, the Mycroft Artificial Intelligence platform";
+    homepage = "https://github.com/MycroftAI/mycroft-core";
+    license = licenses.asl20;
+    maintainers = teams.mycroft.members;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/servers/mycroft/default.nix b/pkgs/servers/mycroft/default.nix
new file mode 100644
index 000000000000..add046ad1b51
--- /dev/null
+++ b/pkgs/servers/mycroft/default.nix
@@ -0,0 +1,4 @@
+{ callPackage, ... }:
+{
+  core = callPackage ./core.nix { };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f4fc54285df..2de4a40d34ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21781,6 +21781,8 @@ with pkgs;
     buildGoModule = buildGo116Module;
   };
 
+  mycroft = recurseIntoAttrs (callPackage ../servers/mycroft { });
+
   napalm = with python3Packages; toPythonApplication (
     napalm.overridePythonAttrs (attrs: {
       # add community frontends that depend on the napalm python package
