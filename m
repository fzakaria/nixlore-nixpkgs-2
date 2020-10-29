From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.diagrams: init at 0.17.0
Date: Thu, 29 Oct 2020 15:58:45 +0000
Message-ID: <101533.c718849902@nixpkgs.nixlore.dev>
In-Reply-To: <101533@nixpkgs.nixlore.dev>
References: <101533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101533#issuecomment-718849902
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the `setup.py` and `tests` directories don't seem to both be available from a single source, I was wondering if it's _acceptable_ to pull in both sources.

Not quite sure what else can be done if we can't determine how the GitHub sources can be installed or etc.
Anyway, the following seems to work, but feels awfully hacky to me.

I also wonder if sourcing GitHub and pulling the `setup.py` from Pypi would be any better 🤷‍♂️

sources from Pypi with tests from GitHub
``` diff
diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
index 1f05abab32c..bbfa50a5a3c 100644
--- a/pkgs/development/python-modules/diagrams/default.nix
+++ b/pkgs/development/python-modules/diagrams/default.nix
@@ -4,17 +4,28 @@
 , fetchPypi
 , isPy3k
 , graphviz
+, pytestCheckHook
 }:

-buildPythonPackage rec {
+let
   pname = "diagrams";
   version = "0.17.0";
+  gitHubSrc = fetchFromGitHub {
+    owner = "mingrammer";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1h5i9xb4fsmy81sznvqycxl712d9k695vznkpx2wm1ki7hvz86s8";
+  };
+in
+buildPythonPackage rec {
   disabled = ! isPy3k;
+  inherit pname version;

   # TODO consider packaging from Github: https://github.com/mingrammer/diagrams
   # note: outscale package is broken, __init__.py is missing
   src = fetchPypi {
     inherit pname version;
+
     sha256 = "17v5nzswva74bawxrvkza8a5d9aqyhb2gkncp3fqv6rszmk62hw6";
   };

@@ -22,6 +33,8 @@ buildPythonPackage rec {
     ./diags_fix_aliases.patch
   ];

+  checkInputs = [ pytestCheckHook ];
+
   # This script is patching setup.py from the pypi tarball, to retain
   # the png images which this library uses to generate diagrams.
   postPatch = ''
@@ -55,6 +68,8 @@ buildPythonPackage rec {
       done
       echo "    ],)"
     } >> setup.py
+
+    cp -r ${gitHubSrc}/tests .
   '';

   buildInputs = [ graphviz ];
```
