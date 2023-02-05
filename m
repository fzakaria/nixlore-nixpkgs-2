From: "Mateen Ulhaq" <mulhaq2005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python310Packages.evaluate: init at 0.4.0
Date: Sun, 05 Feb 2023 06:48:40 +0000
Message-ID: <214694.patch.c560e29ec050@nixpkgs.nixlore.dev>
In-Reply-To: <214694@nixpkgs.nixlore.dev>
References: <214694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214694/commits/c560e29ec0507fd16a5e1dc0e6b9256993d9e1cd
X-GitHub-Login: YodaEmbedding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/evaluate/default.nix       | 141 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 143 insertions(+)
 create mode 100644 pkgs/development/python-modules/evaluate/default.nix

diff --git a/pkgs/development/python-modules/evaluate/default.nix b/pkgs/development/python-modules/evaluate/default.nix
new file mode 100644
index 000000000000..6173501cc42a
--- /dev/null
+++ b/pkgs/development/python-modules/evaluate/default.nix
@@ -0,0 +1,141 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+
+  # REQUIRED DEPENDENCIES:
+, datasets
+, dill
+, fsspec
+, huggingface-hub
+, importlib-metadata
+, multiprocess
+, numpy
+, packaging
+, pandas
+, requests
+, responses
+, tqdm
+, xxhash
+
+  # EVERYTHING THAT FOLLOWS ARE CHECK DEPENDENCIES:
+, pytestCheckHook
+
+  # test dependencies
+, absl-py
+, cer # for characTER
+, charcut # for charcut_mt
+, nltk # for NIST and probably others
+, pytest-datadir
+, pytest-xdist
+
+  # optional dependencies
+, tensorflow
+, torch
+
+  # metrics dependencies
+  # , bert_score
+  # , jiwer
+  # , mauve-text
+  # , rouge_score
+  # , sacrebleu
+, sacremoses
+, scikit-learn
+, scipy
+, sentencepiece # for bleurt
+, seqeval
+, transformers # for evaluator
+, trectools
+
+  # to speed up pip backtracking
+, requests-file
+, six
+, texttable
+, tldextract
+, toml
+, unidecode
+, werkzeug
+}:
+
+buildPythonPackage
+rec {
+  pname = "evaluate";
+  version = "0.4.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-vWpZh5vprhO2gWhOVq4+bqZXBzxEE7MDNenvqYVuT0Q=";
+  };
+
+  propagatedBuildInputs = [
+    datasets
+    dill
+    fsspec
+    huggingface-hub
+    importlib-metadata
+    multiprocess
+    numpy
+    packaging
+    pandas
+    requests
+    responses
+    tqdm
+    xxhash
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+
+    # test dependencies
+    absl-py
+    cer # for characTER
+    charcut # for charcut_mt
+    nltk # for NIST and probably others
+    pytest-datadir
+    pytest-xdist
+
+    # optional dependencies
+    tensorflow
+    torch
+
+    # metrics dependencies
+    # bert_score
+    # jiwer
+    # mauve-text
+    # rouge_score
+    # sacrebleu
+    sacremoses
+    scikit-learn
+    scipy
+    sentencepiece # for bleurt
+    seqeval
+    transformers # for evaluator
+    trectools
+
+    # to speed up pip backtracking
+    requests-file
+    six
+    texttable
+    tldextract
+    toml
+    unidecode
+    werkzeug
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "responses<0.19" "responses"
+      # As of 2023-02-05, nixpkgs responses==0.22.0
+  '';
+
+  pythonImportsCheck = [
+    "evaluate"
+  ];
+
+  meta = with lib; {
+    description = "A library for easily evaluating machine learning models and datasets";
+    homepage = "https://github.com/huggingface/evaluate";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ YodaEmbedding ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c565bb90f3b3..46e0bed48eb9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3123,6 +3123,8 @@ self: super: with self; {
 
   ev3dev2 = callPackage ../development/python-modules/ev3dev2 { };
 
+  evaluate = callPackage ../development/python-modules/evaluate { };
+
   evdev = callPackage ../development/python-modules/evdev { };
 
   eve = callPackage ../development/python-modules/eve { };
