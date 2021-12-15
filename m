From: "Tracy Wadleigh" <tracy@compoundeye.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dvc: 0.24.3 -> 2.9.2
Date: Wed, 15 Dec 2021 17:50:46 +0000
Message-ID: <150868.patch.5213654f35b5@nixpkgs.nixlore.dev>
In-Reply-To: <150868@nixpkgs.nixlore.dev>
References: <150868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150868/commits/5213654f35b5e3fe55c7568eb26133d1abb91a31
X-GitHub-Login: twadleigh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/dvc/default.nix        | 238 +++++++++++++++---
 .../version-management/dvc/dvc-daemon.patch   |  21 --
 2 files changed, 202 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/applications/version-management/dvc/dvc-daemon.patch

diff --git a/pkgs/applications/version-management/dvc/default.nix b/pkgs/applications/version-management/dvc/default.nix
index ac1659cccf8b..fe099582e03c 100644
--- a/pkgs/applications/version-management/dvc/default.nix
+++ b/pkgs/applications/version-management/dvc/default.nix
@@ -1,60 +1,226 @@
 { lib
 , python3Packages
 , fetchFromGitHub
-, enableGoogle ? false
-, enableAWS ? false
-, enableAzure ? false
-, enableSSH ? false
 }:
 
 with python3Packages;
+
+let
+
+  aiohttp-retry = buildPythonPackage rec {
+    pname = "aiohttp_retry";
+    version = "2.4.6";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "KIwaDZO0s62SkQxWoDJsawVcfhNFAnsm8XOsGFlKl9o=";
+    };
+
+    propagatedBuildInputs = [ aiohttp ];
+  };
+
+  commonmark = buildPythonPackage rec {
+    pname = "commonmark";
+    version = "0.9.1";
+
+    propagatedBuildInputs = [
+    ];
+    doCheck = false;
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "RS+dyFm+fwZjHdyzKLaRnGeYSsplTl/vs5FNVGka7WA=";
+    };
+  };
+
+  dictdiffer = buildPythonPackage rec {
+    pname = "dictdiffer";
+    version = "0.9.0";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "F7rPX7/mE8zxttUSvXZuayH7eYgioTOqhgmLismZdXg=";
+    };
+
+    propagatedBuildInputs = [ setuptools-scm pytest-runner ];
+    checkInputs = [ pytest ];
+    doCheck = false;
+  };
+
+  flatten-dict = buildPythonPackage rec {
+    pname = "flatten-dict";
+    version = "0.4.2";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "UGqWtub4Bbga5GoPnzEpC+tfp53tnYDb4bf6I2q0MHY=";
+    };
+
+    propagatedBuildInputs = [ six ];
+  };
+
+  mailchecker = buildPythonPackage rec {
+    pname = "mailchecker";
+    version = "4.1.6";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "v1blkN3lnrdJjYIm5G+8WjnhNhVIe9l9LLKd3SNA4Gk=";
+    };
+  };
+
+  python-benedict = buildPythonPackage rec {
+    pname = "python-benedict";
+    version = "0.24.3";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "+de0HL5/55s98MEiherPKXoVf6e12dpGETKQirE8OQ8=";
+    };
+
+    propagatedBuildInputs = [
+      ftfy
+      mailchecker
+      phonenumbers
+      python-dateutil
+      python-fsutil
+      python-slugify
+      pyyaml
+      requests
+      six
+      toml
+      xmltodict
+    ];
+
+    checkInputs = [ pytest ];
+    doCheck = false;
+  };
+
+  python-fsutil = buildPythonPackage rec {
+    pname = "python-fsutil";
+    version = "0.5.0";
+
+    propagatedBuildInputs = [ requests ];
+
+    checkInputs = [ pytest codecov coverage tox ];
+    doCheck = false;
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "AqNHVA0QwWFjkKU2ztc/1n340BxJn0l9CrPeP7sjbw4=";
+    };
+  };
+
+  rich = buildPythonPackage rec {
+    pname = "rich";
+    version = "10.16.1";
+
+    propagatedBuildInputs = [
+      pygments
+      commonmark
+      colorama
+    ];
+    doCheck = false;
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "SUnnPeMheE72Zk67yFSsgrIP9gsoZQl7k/O5tB4w2ic=";
+    };
+  };
+
+  scmrepo = buildPythonPackage
+    rec {
+      pname = "scmrepo";
+      version = "0.0.4";
+
+      format = "pyproject";
+
+      src = fetchPypi {
+        inherit pname version;
+        sha256 = "4ApG8cX1YMNbr9eS/RSwcUThotHDhOIKtEol9fHXwzU=";
+      };
+
+      propagatedBuildInputs = [
+        GitPython
+        dulwich
+        pygit2
+        pygtrie
+        fsspec
+        pathspec
+        asyncssh
+        funcy
+      ];
+    };
+
+  shtab = buildPythonPackage rec {
+    pname = "shtab";
+    version = "1.5.2";
+
+    src = fetchPypi {
+      inherit pname version;
+      sha256 = "N4ucFl1QqLv0N5tZhxA2UHuEexS14BT31gthU6xR6tA=";
+    };
+
+    nativeBuildInputs = [ setuptools setuptools_scm ];
+    doCheck = false;
+  };
+
+in
+
 buildPythonApplication rec {
   pname = "dvc";
-  version = "0.24.3";
-
-  # PyPi only has wheel
-  src = fetchFromGitHub {
-    owner = "iterative";
-    repo = "dvc";
-    rev = version;
-    sha256 = "1wqq4i23hppilp20fx5a5nj93xwf3wwwr2f8aasvn6jkv2l22vpl";
+  version = "2.9.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "VDJXkHqEOVLES9seqE8q4z2Gk1hMEXXrSeuV2gwqLkk=";
   };
 
+  nativeBuildInputs = [
+    setuptools-scm
+    setuptools-scm-git-archive
+  ];
+
   propagatedBuildInputs = [
     ply
-    configparser
-    zc_lockfile
-    future
     colorama
     configobj
-    networkx
-    pyyaml
-    GitPython
-    setuptools
     nanotime
     pyasn1
-    schema
-    jsonpath_rw
+    voluptuous
     requests
     grandalf
-    asciimatics
     distro
     appdirs
-  ]
-  ++ lib.optional enableGoogle google-cloud-storage
-  ++ lib.optional enableAWS boto3
-  ++ lib.optional enableAzure azure-storage-blob
-  ++ lib.optional enableSSH paramiko;
-
-  # tests require access to real cloud services
-  # nix build tests have to be isolated and run locally
-  doCheck = false;
-
-  patches = [ ./dvc-daemon.patch ];
+    ruamel-yaml
+    toml
+    funcy
+    pathspec
+    shortuuid
+    tqdm
+    packaging
+    zc_lockfile
+    flufl_lock
+    networkx
+    psutil
+    pydot
+    flatten-dict
+    tabulate
+    pygtrie
+    dpath
+    shtab
+    rich
+    dictdiffer
+    python-benedict
+    pyparsing
+    typing-extensions
+    fsspec
+    aiohttp-retry
+    diskcache
+    scmrepo
+  ];
 
-  postPatch = ''
-    substituteInPlace dvc/daemon.py --subst-var-by dvc "$out/bin/dcv"
-  '';
+  doCheck = false;
 
   meta = with lib; {
     description = "Version Control System for Machine Learning Projects";
diff --git a/pkgs/applications/version-management/dvc/dvc-daemon.patch b/pkgs/applications/version-management/dvc/dvc-daemon.patch
deleted file mode 100644
index 5c2d363b17f1..000000000000
--- a/pkgs/applications/version-management/dvc/dvc-daemon.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/dvc/daemon.py b/dvc/daemon.py
-index 1d67a37..7ce6fde 100644
---- a/dvc/daemon.py
-+++ b/dvc/daemon.py
-@@ -67,14 +67,8 @@ def daemon(args):
-     Args:
-         args (list): list of arguments to append to `dvc daemon` command.
-     """
--    cmd = [sys.executable]
--    if not is_binary():
--        cmd += ['-m', 'dvc']
--    cmd += ['daemon', '-q'] + args
--
--    env = fix_env()
--    file_path = os.path.abspath(inspect.stack()[0][1])
--    env['PYTHONPATH'] = os.path.dirname(os.path.dirname(file_path))
-+    cmd = [ "@dvc@" , "daemon", "-q"] + args
-+    env = None
- 
-     logger.debug("Trying to spawn '{}' with env '{}'".format(cmd, env))
- 
