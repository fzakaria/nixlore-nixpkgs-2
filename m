From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyro-ppl: remove due to prolonged breakage
Date: Thu, 13 Aug 2020 16:18:53 +0000
Message-ID: <95350.patch.a0de804fdb1a@nixpkgs.nixlore.dev>
In-Reply-To: <95350@nixpkgs.nixlore.dev>
References: <95350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95350/commits/a0de804fdb1abdb33f60e3830704f644093deb86
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyro-ppl/default.nix       | 39 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyro-ppl/default.nix

diff --git a/pkgs/development/python-modules/pyro-ppl/default.nix b/pkgs/development/python-modules/pyro-ppl/default.nix
deleted file mode 100644
index 81d4c47652ac..000000000000
--- a/pkgs/development/python-modules/pyro-ppl/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ buildPythonPackage, fetchPypi, lib, pytorch, contextlib2
-, graphviz, networkx, six, opt-einsum, tqdm }:
-buildPythonPackage rec {
-  version = "1.3.1";
-  pname = "pyro-ppl";
-
-  src = fetchPypi {
-    inherit version pname;
-    sha256 = "a034d9311d4715a2e8e127e0a4dd2996cbd34c4b85ac57b02b277c176b0a62ff";
-  };
-
-  propagatedBuildInputs = [
-    pytorch
-    contextlib2
-    # TODO(tom): graphviz pulls in a lot of dependencies - make
-    # optional when some time to figure out how.
-    graphviz
-    networkx
-    six
-    opt-einsum
-    tqdm
-  ];
-
-  # pyro not shipping tests do simple smoke test instead
-  checkPhase = ''
-    python -c "import pyro"
-    python -c "import pyro.distributions"
-    python -c "import pyro.infer"
-    python -c "import pyro.optim"
-  '';
-
-  meta = {
-    description = "A Python library for probabilistic modeling and inference";
-    homepage = "http://pyro.ai";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ teh ];
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 08ef76a0246a..51038a602ffb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4039,8 +4039,6 @@ in {
     cudaSupport = pkgs.config.cudaSupport or false;
   };
 
-  pyro-ppl = callPackage ../development/python-modules/pyro-ppl {};
-
   opt-einsum = if isPy27 then
       callPackage ../development/python-modules/opt-einsum/2.nix {}
     else
