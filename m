From: "Nate Smith" <nate@theinternate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aider: init at 0.14.2
Date: Tue, 10 Oct 2023 19:38:04 +0000
Message-ID: <260280.patch.7c9313879375@nixpkgs.nixlore.dev>
In-Reply-To: <260280@nixpkgs.nixlore.dev>
References: <260280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260280/commits/7c931387937518ac2f9584317167b48cd317f3d0
X-GitHub-Login: nwjsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/llm/aider/default.nix | 83 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 +
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/tools/llm/aider/default.nix

diff --git a/pkgs/tools/llm/aider/default.nix b/pkgs/tools/llm/aider/default.nix
new file mode 100644
index 000000000000..30ea144391cd
--- /dev/null
+++ b/pkgs/tools/llm/aider/default.nix
@@ -0,0 +1,83 @@
+{ lib
+, python3
+, fetchFromGitHub
+, universal-ctags
+, portaudio
+}:
+let
+  version = "0.14.2";
+in
+python3.pkgs.buildPythonApplication rec {
+  pname = "aider";
+  format = "setuptools";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "paul-gauthier";
+    repo = "aider";
+    rev = "v${version}";
+    hash = "sha256-JDhpIMgA4Fa68XnuYdH0oSo5vswtwzOs5AeT46PVQbc=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    universal-ctags
+    aiohttp
+    aiosignal
+    async-timeout
+    attrs
+    backoff
+    certifi
+    charset-normalizer
+    configargparse
+    diskcache
+    frozenlist
+    gitdb
+    gitpython
+    idna
+    jsonschema
+    markdown-it-py
+    mdurl
+    multidict
+    networkx
+    numpy
+    openai
+    packaging
+    prompt-toolkit
+    pygments
+    pyyaml
+    requests
+    rich
+    scipy
+    smmap
+    sounddevice
+    soundfile
+    tiktoken
+    tqdm
+    urllib3
+    wcwidth
+    yarl
+  ] ++ [
+    portaudio
+    universal-ctags
+  ];
+
+  postPatch = ''
+    substituteInPlace aider/repomap.py \
+      --replace '"ctags"' '"${universal-ctags}/bin/ctags"'
+  '';
+
+  # Tests require a Git repository
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "aider"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/paul-gauthier/aider/raw/v${version}/HISTORY.md";
+    description = "AI pair programming in your terminal";
+    homepage = "https://github.com/paul-gauthier/aider";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ nwjsmith ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0bbc81b0ca74..e25db0441327 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -234,6 +234,8 @@ with pkgs;
 
   adcli = callPackage ../os-specific/linux/adcli { };
 
+  aider = callPackage ../tools/llm/aider { };
+
   alda = callPackage ../development/interpreters/alda { };
 
   align = callPackage ../tools/text/align { };
