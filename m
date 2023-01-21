From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP init mimic3
Date: Sat, 21 Jan 2023 04:15:31 +0000
Message-ID: <211873.patch.8fa6cc58597e@nixpkgs.nixlore.dev>
In-Reply-To: <211873@nixpkgs.nixlore.dev>
References: <211873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211873/commits/8fa6cc58597e25b57984aadd38933f454ec3cd14
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mimic3/default.nix    | 55 +++++++++++++
 .../python-modules/epitran/default.nix        | 44 +++++++++++
 .../python-modules/panphon/default.nix        | 41 ++++++++++
 .../python-modules/phonemes2ids/default.nix   | 29 +++++++
 .../python-modules/quart-cors/default.nix     | 45 +++++++++++
 .../python-modules/quart/default.nix          | 78 +++++++++++++++++++
 .../python-modules/swagger-ui-py/default.nix  | 58 ++++++++++++++
 .../python-modules/xdgenvpy/default.nix       | 28 +++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            | 14 ++++
 10 files changed, 394 insertions(+)
 create mode 100644 pkgs/applications/audio/mimic3/default.nix
 create mode 100644 pkgs/development/python-modules/epitran/default.nix
 create mode 100644 pkgs/development/python-modules/panphon/default.nix
 create mode 100644 pkgs/development/python-modules/phonemes2ids/default.nix
 create mode 100644 pkgs/development/python-modules/quart-cors/default.nix
 create mode 100644 pkgs/development/python-modules/quart/default.nix
 create mode 100644 pkgs/development/python-modules/swagger-ui-py/default.nix
 create mode 100644 pkgs/development/python-modules/xdgenvpy/default.nix

diff --git a/pkgs/applications/audio/mimic3/default.nix b/pkgs/applications/audio/mimic3/default.nix
new file mode 100644
index 000000000000..bbad4a032eb3
--- /dev/null
+++ b/pkgs/applications/audio/mimic3/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, fetchFromGitHub
+, python3
+, python3Packages
+, onnxruntime
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "mimic3";
+  version = "0.2.4";
+
+  src = fetchFromGitHub {
+    owner = "MycroftAI";
+    repo = "mimic3";
+    rev = "refs/tags/release/v${version}";
+    sha256 = "sha256-/uL0YGblDUWTGeIFK0ILadJ6tE0u3sj/ovfoWJ4UkRk=";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements.txt \
+      --replace 'epitran==1.17' 'epitran' \
+      --replace 'swagger-ui-py>=21,<22' 'swagger-ui-py'
+
+    substituteInPlace mimic3_tts/tts.py --replace \
+      'providers = None' \
+      'providers = ["DnnlExecutionProvider", "CPUExecutionProvider"]'
+  '';
+
+  # TODO mimic3 can't find libonnxruntime_providers_shared.so
+  buildInputs = [ onnxruntime ];
+
+  propagatedBuildInputs = with python3Packages; [
+    dataclasses-json
+    epitran
+    espeak-phonemizer
+    gruut
+    numpy
+    python3Packages.onnxruntime
+    phonemes2ids
+    quart
+    quart-cors
+    requests
+    swagger-ui-py
+    tqdm
+    xdgenvpy
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/MycroftAI/mimic3/releases/tag/release%2Fv${version}";
+    description = "A fast local neural text to speech engine for Mycroft";
+    homepage = "https://mycroft.ai/mimic-3/";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ felschr ];
+  };
+}
diff --git a/pkgs/development/python-modules/epitran/default.nix b/pkgs/development/python-modules/epitran/default.nix
new file mode 100644
index 000000000000..c87df6c6d700
--- /dev/null
+++ b/pkgs/development/python-modules/epitran/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytest
+, setuptools
+, regex
+, panphon
+, marisa-trie
+, requests
+}:
+
+buildPythonPackage rec {
+  pname = "epitran";
+  version = "1.24";
+
+  src = fetchFromGitHub {
+    owner = "dmort27";
+    repo = "epitran";
+    rev = "refs/tags/${version}";
+    hash = "sha256-AH4q8J5oMaUVJ559qe/ZlJXlCcGdxWnxMhnZKCH5Rlk=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace 'panphon>=0.20' 'panphon'
+  '';
+
+  propagatedBuildInputs = [
+    setuptools
+    regex
+    panphon
+    marisa-trie
+    requests
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/dmort27/epitran/releases/tag/${version}";
+    description = "A tool for transcribing orthographic text as IPA (International Phonetic Alphabet)";
+    homepage = "https://github.com/dmort27/epitran";
+    license = licenses.mit;
+    maintainers = with maintainers; [ felschr ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/python-modules/panphon/default.nix b/pkgs/development/python-modules/panphon/default.nix
new file mode 100644
index 000000000000..1d47eaeab8e0
--- /dev/null
+++ b/pkgs/development/python-modules/panphon/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, unicodecsv
+, pyyaml
+, regex
+, numpy
+, editdistance
+, munkres
+}:
+
+buildPythonPackage rec {
+  pname = "panphon";
+  version = "0.19.1";
+
+  src = fetchFromGitHub {
+    owner = "dmort27";
+    repo = "panphon";
+    rev = "refs/tags/${version}";
+    hash = "sha256-uKiTOJ3pPy1mZQHNPsEaomXPWRSClSGoY7dpa11lAuI=";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+    unicodecsv
+    pyyaml
+    regex
+    numpy
+    editdistance
+    munkres
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/dmort27/panphon/releases/tag/${version}";
+    description = "Python package and data files for manipulating phonological segments (phones, phonemes) in terms of universal phonological features.";
+    homepage = "https://github.com/dmort27/panphon";
+    license = licenses.mit;
+    maintainers = with maintainers; [ felschr ];
+  };
+}
diff --git a/pkgs/development/python-modules/phonemes2ids/default.nix b/pkgs/development/python-modules/phonemes2ids/default.nix
new file mode 100644
index 000000000000..1d031db6869f
--- /dev/null
+++ b/pkgs/development/python-modules/phonemes2ids/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "phonemes2ids";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "rhasspy";
+    repo = "phonemes2ids";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-av8bdFoGjVhlfm/1SKR6+HWpEoLMcp+oR/+zE9VAeqA=";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/rhasspy/phonemes2ids/releases/tag/v${version}";
+    description = "Flexible tool for assigning integer ids to phonemes";
+    homepage = "https://github.com/rhasspy/phonemes2ids";
+    license = licenses.mit;
+    maintainers = with maintainers; [ felschr ];
+  };
+}
diff --git a/pkgs/development/python-modules/quart-cors/default.nix b/pkgs/development/python-modules/quart-cors/default.nix
new file mode 100644
index 000000000000..b9d04e548c02
--- /dev/null
+++ b/pkgs/development/python-modules/quart-cors/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, fetchpatch
+, poetry-core
+, quart
+, pytestCheckHook
+, pytest-cov
+, pytest-asyncio
+}:
+
+buildPythonPackage rec {
+  pname = "quart-cors";
+  version = "0.5.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "pgjones";
+    repo = "quart-cors";
+    rev = "refs/tags/${version}";
+    hash = "sha256-fSSIHv0bXoyOy9Z1ErKqXqrLlq88ghZaCVAmuUb5Y2c";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "quart-testing-rename";
+      url = "https://github.com/pgjones/quart-cors/commit/b7c156cf6a7dc4c4ec7211a851a212c7a2832eab.patch";
+      hash = "sha256-2Wm7BoJNMw3PJR2yiomst4KUKKYX1x3gUXwzcyu1RX0=";
+    })
+  ];
+
+  nativeBuildInputs = [ poetry-core ];
+
+  propagatedBuildInputs = [ quart ];
+
+  checkInputs = [ pytestCheckHook pytest-cov pytest-asyncio ];
+
+  meta = with lib; {
+    changelog = "https://github.com/pgjones/quart-cors/releases/tag/${version}";
+    description = "Quart-CORS is an extension for Quart to enable and control Cross Origin Resource Sharing, CORS.";
+    homepage = "https://github.com/pgjones/quart-cors";
+    license = licenses.mit;
+    maintainers = with maintainers; [ felschr ];
+  };
+}
diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
new file mode 100644
index 000000000000..4e85d6fea403
--- /dev/null
+++ b/pkgs/development/python-modules/quart/default.nix
@@ -0,0 +1,78 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, fetchpatch
+, poetry-core
+, aiofiles
+, blinker
+, click
+, hypercorn
+, importlib-metadata
+, itsdangerous
+, jinja2
+, markupsafe
+, pydata-sphinx-theme
+, python-dotenv
+, typing-extensions
+, werkzeug
+, pytestCheckHook
+, pytest-cov
+, pytest-asyncio
+, hypothesis
+, mock
+}:
+
+buildPythonPackage rec {
+  pname = "quart";
+  version = "0.18.3";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "pallets";
+    repo = "quart";
+    rev = "refs/tags/${version}";
+    hash = "sha256-aQM8kEhienBG+/zQQ8C/DKiDIMF3l9rq8HSAvg7wvLM=";
+  };
+
+  patches = [
+    # see https://github.com/pallets/quart/issues/202
+    (fetchpatch {
+      name = "fix-py-module-issues";
+      url = "https://github.com/pallets/quart/commit/88b9691a554f8b5676ec5c21d602203a9ab0d401.patch";
+      hash = "sha256-jTeTy24d5aO84PenvJ5efFHuIStVw7ev3qCLyd3PU2U=";
+    })
+  ];
+
+  nativeBuildInputs = [ poetry-core ];
+
+  propagatedBuildInputs = [
+    aiofiles
+    blinker
+    click
+    hypercorn
+    importlib-metadata
+    itsdangerous
+    jinja2
+    markupsafe
+    pydata-sphinx-theme
+    python-dotenv
+    typing-extensions
+    werkzeug
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    pytest-cov
+    pytest-asyncio
+    hypothesis
+    mock
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/pallets/quart/releases/tag/${version}";
+    description = "An async Python micro framework for building web applications.";
+    homepage = "https://github.com/pallets/quart";
+    license = licenses.mit;
+    maintainers = with maintainers; [ felschr ];
+  };
+}
diff --git a/pkgs/development/python-modules/swagger-ui-py/default.nix b/pkgs/development/python-modules/swagger-ui-py/default.nix
new file mode 100644
index 000000000000..b21d48d89042
--- /dev/null
+++ b/pkgs/development/python-modules/swagger-ui-py/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, jinja2
+, pyyaml
+, pytestCheckHook
+, requests
+, uvicorn
+, tornado
+, flask
+, falcon
+, aiohttp
+, bottle
+, sanic
+, quart
+, starlette
+, chalice
+}:
+
+buildPythonPackage rec {
+  pname = "swagger-ui-py";
+  version = "22.07.13";
+
+  src = fetchFromGitHub {
+    owner = "PWZER";
+    repo = "swagger-ui-py";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Mf4pPUsQp7DN6QU31bLx2F5TBhPsDjkEuvGCkakRFPU=";
+  };
+
+  propagatedBuildInputs = [ jinja2 pyyaml ];
+
+  checkInputs = [
+    pytestCheckHook
+    requests
+    uvicorn
+    tornado
+    flask
+    falcon
+    aiohttp
+    bottle
+    sanic
+    quart
+    starlette
+    chalice
+  ];
+
+  # TODO check phase hangs
+  doCheck = false;
+
+  meta = with lib; {
+    changelog = "https://github.com/PWZER/swagger-ui-py/releases/tag/v${version}";
+    description = "Swagger UI for Python web framework, such Tornado, Flask and Sanic.";
+    homepage = "https://pwzer.github.io/swagger-ui-py/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ felschr ];
+  };
+}
diff --git a/pkgs/development/python-modules/xdgenvpy/default.nix b/pkgs/development/python-modules/xdgenvpy/default.nix
new file mode 100644
index 000000000000..f71f1fabfd79
--- /dev/null
+++ b/pkgs/development/python-modules/xdgenvpy/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitLab
+, pytestCheckHook
+, pytest-cov
+}:
+
+buildPythonPackage rec {
+  pname = "xdgenvpy";
+  version = "2.3.5";
+
+  src = fetchFromGitLab {
+    owner = "deliberist";
+    repo = "xdgenvpy";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-SZcvLVrHw9SsJ71ULzO3pWmhX4dnV8eG7eiUut4Gp1o=";
+  };
+
+  checkInputs = [ pytestCheckHook pytest-cov ];
+
+  meta = with lib; {
+    changelog = "https://gitlab.com/deliberist/xdgenvpy/-/blob/v${version}/CHANGELOG.md";
+    description = "An XDG Base Directory Specification utility for accessing XDG environment variables.";
+    homepage = "https://gitlab.com/deliberist/xdgenvpy";
+    license = licenses.mit;
+    maintainers = with maintainers; [ felschr ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a5d3d46f7f1..c31226ab31c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30928,6 +30928,8 @@ with pkgs;
 
   mimic = callPackage ../applications/audio/mimic { };
 
+  mimic3 = callPackage ../applications/audio/mimic3 { };
+
   meh = callPackage ../applications/graphics/meh {};
 
   mixxx = libsForQt5.callPackage ../applications/audio/mixxx { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7cc0f49178e9..4a831b61ae3d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3049,6 +3049,8 @@ self: super: with self; {
 
   ephemeral-port-reserve = callPackage ../development/python-modules/ephemeral-port-reserve { };
 
+  epitran = callPackage ../development/python-modules/epitran { };
+
   epson-projector = callPackage ../development/python-modules/epson-projector { };
 
   eradicate = callPackage ../development/python-modules/eradicate { };
@@ -6788,6 +6790,8 @@ self: super: with self; {
 
   panflute = callPackage ../development/python-modules/panflute { };
 
+  panphon = callPackage ../development/python-modules/panphon { };
+
   papermill = callPackage ../development/python-modules/papermill { };
 
   openpaperwork-core = callPackage ../applications/office/paperwork/openpaperwork-core.nix { };
@@ -6992,6 +6996,8 @@ self: super: with self; {
 
   phone-modem = callPackage ../development/python-modules/phone-modem { };
 
+  phonemes2ids = callPackage ../development/python-modules/phonemes2ids { };
+
   phonenumbers = callPackage ../development/python-modules/phonenumbers { };
 
   micloud = callPackage ../development/python-modules/micloud { };
@@ -9717,6 +9723,10 @@ self: super: with self; {
 
   quantum-gateway = callPackage ../development/python-modules/quantum-gateway { };
 
+  quart = callPackage ../development/python-modules/quart { };
+
+  quart-cors = callPackage ../development/python-modules/quart-cors { };
+
   querystring_parser = callPackage ../development/python-modules/querystring-parser { };
 
   questionary = callPackage ../development/python-modules/questionary { };
@@ -11068,6 +11078,8 @@ self: super: with self; {
 
   swagger-ui-bundle = callPackage ../development/python-modules/swagger-ui-bundle { };
 
+  swagger-ui-py = callPackage ../development/python-modules/swagger-ui-py { };
+
   swift = callPackage ../development/python-modules/swift { };
 
   swisshydrodata = callPackage ../development/python-modules/swisshydrodata { };
@@ -12297,6 +12309,8 @@ self: super: with self; {
 
   xdg = callPackage ../development/python-modules/xdg { };
 
+  xdgenvpy = callPackage ../development/python-modules/xdgenvpy { };
+
   xdis = callPackage ../development/python-modules/xdis { };
 
   xdot = callPackage ../development/python-modules/xdot {
