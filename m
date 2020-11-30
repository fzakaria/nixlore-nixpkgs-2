From: "Nicholas von Klitzing" <nicholas.v.klitzing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] Revert "Fixed top-level formatting"
Date: Mon, 30 Nov 2020 21:28:53 +0000
Message-ID: <105496.patch.99877956ce8e@nixpkgs.nixlore.dev>
In-Reply-To: <105496@nixpkgs.nixlore.dev>
References: <105496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105496/commits/99877956ce8e00da642d3cd78e78481a03a21438
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-fmt reformatted the entire file

This reverts commit d36e7615db15df3c8c0885e61823fa7dc36b17b9.
---
 pkgs/top-level/python-packages.nix | 844 +++++++++++++----------------
 1 file changed, 372 insertions(+), 472 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 25f248b94d5e..304e76fd6ab8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14,6 +14,7 @@
 with pkgs.lib;
 
 self:
+
 let
   inherit (self) callPackage;
   inherit (python.passthru) isPy27 isPy35 isPy36 isPy37 isPy38 isPy39 isPy3k isPyPy pythonAtLeast pythonOlder;
@@ -29,40 +30,37 @@ let
       ff = f origArgs;
       overrideWith = newArgs: origArgs // (if pkgs.lib.isFunction newArgs then newArgs origArgs else newArgs);
     in
-    if builtins.isAttrs ff then
-      (ff // {
+      if builtins.isAttrs ff then (ff // {
         overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
       })
-    else if builtins.isFunction ff then {
-      overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
-      __functor = self: ff;
-    }
-    else ff;
+      else if builtins.isFunction ff then {
+        overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
+        __functor = self: ff;
+      }
+      else ff;
 
-  buildPythonPackage = makeOverridablePythonPackage (makeOverridable (callPackage ../development/interpreters/python/mk-python-derivation.nix {
-    inherit namePrefix;# We want Python libraries to be named like e.g. "python3.6-${name}"
-    inherit toPythonModule;# Libraries provide modules
+  buildPythonPackage = makeOverridablePythonPackage ( makeOverridable (callPackage ../development/interpreters/python/mk-python-derivation.nix {
+    inherit namePrefix;     # We want Python libraries to be named like e.g. "python3.6-${name}"
+    inherit toPythonModule; # Libraries provide modules
   }));
 
-  buildPythonApplication = makeOverridablePythonPackage (makeOverridable (callPackage ../development/interpreters/python/mk-python-derivation.nix {
-    namePrefix = ""; # Python applications should not have any prefix
-    toPythonModule = x: x; # Application does not provide modules.
+  buildPythonApplication = makeOverridablePythonPackage ( makeOverridable (callPackage ../development/interpreters/python/mk-python-derivation.nix {
+    namePrefix = "";        # Python applications should not have any prefix
+    toPythonModule = x: x;  # Application does not provide modules.
   }));
 
   # See build-setupcfg/default.nix for documentation.
   buildSetupcfg = import ../build-support/build-setupcfg self;
 
-  fetchPypi = callPackage ../development/interpreters/python/fetchpypi.nix { };
+  fetchPypi = callPackage ../development/interpreters/python/fetchpypi.nix {};
 
   # Check whether a derivation provides a Python module.
   hasPythonModule = drv: drv?pythonModule && drv.pythonModule == python;
 
   # Get list of required Python modules given a list of derivations.
-  requiredPythonModules = drvs:
-    let
-      modules = filter hasPythonModule drvs;
-    in
-    unique ([ python ] ++ modules ++ concatLists (catAttrs "requiredPythonModules" modules));
+  requiredPythonModules = drvs: let
+    modules = filter hasPythonModule drvs;
+  in unique ([python] ++ modules ++ concatLists (catAttrs "requiredPythonModules" modules));
 
   # Create a PYTHONPATH from a list of derivations. This function recurses into the items to find derivations
   # providing Python modules.
@@ -73,9 +71,9 @@ let
 
   # Convert derivation to a Python module.
   toPythonModule = drv:
-    drv.overrideAttrs (oldAttrs: {
+    drv.overrideAttrs( oldAttrs: {
       # Use passthru in order to prevent rebuilds when possible.
-      passthru = (oldAttrs.passthru or { }) // {
+      passthru = (oldAttrs.passthru or {})// {
         pythonModule = python;
         pythonPath = [ ]; # Deprecated, for compatibility.
         requiredPythonModules = requiredPythonModules drv.propagatedBuildInputs;
@@ -84,8 +82,8 @@ let
 
   # Convert a Python library to an application.
   toPythonApplication = drv:
-    drv.overrideAttrs (oldAttrs: {
-      passthru = (oldAttrs.passthru or { }) // {
+    drv.overrideAttrs( oldAttrs: {
+      passthru = (oldAttrs.passthru or {}) // {
         # Remove Python prefix from name so we have a "normal" name.
         # While the prefix shows up in the store path, it won't be
         # used by `nix-env`.
@@ -97,8 +95,7 @@ let
   disabledIf = x: drv:
     if x then throw "${removePythonPrefix (drv.pname or drv.name)} not supported for interpreter ${python.executable}" else drv;
 
-in
-{
+in {
 
   inherit (python.passthru) isPy27 isPy35 isPy36 isPy37 isPy38 isPy39 isPy3k isPyPy pythonAtLeast pythonOlder;
   inherit python bootstrapped-pip buildPythonPackage buildPythonApplication;
@@ -128,7 +125,7 @@ in
 
   # helpers
 
-  wrapPython = callPackage ../development/interpreters/python/wrap-python.nix { inherit python;inherit (pkgs) makeSetupHook makeWrapper; };
+  wrapPython = callPackage ../development/interpreters/python/wrap-python.nix {inherit python; inherit (pkgs) makeSetupHook makeWrapper; };
 
   # Dont take pythonPackages from "global" pkgs scope to avoid mixing python versions
   pythonPackages = self;
@@ -137,11 +134,10 @@ in
 
   recursivePthLoader = callPackage ../development/python-modules/recursive-pth-loader { };
 
-  setuptools =
-    if isPy27 then
-      callPackage ../development/python-modules/setuptools/44.0.nix { }
-    else
-      callPackage ../development/python-modules/setuptools { };
+  setuptools = if isPy27 then
+    callPackage ../development/python-modules/setuptools/44.0.nix { }
+  else
+    callPackage ../development/python-modules/setuptools { };
 
   aadict = callPackage ../development/python-modules/aadict { };
 
@@ -173,7 +169,7 @@ in
 
   addic7ed-cli = callPackage ../development/python-modules/addic7ed-cli { };
 
-  adguardhome = callPackage ../development/python-modules/adguardhome { };
+  adguardhome= callPackage ../development/python-modules/adguardhome { };
 
   aenum = callPackage ../development/python-modules/aenum { };
 
@@ -395,11 +391,10 @@ in
 
   asdf = callPackage ../development/python-modules/asdf { };
 
-  ase =
-    if isPy27 then
-      callPackage ../development/python-modules/ase/3.17.nix { }
-    else
-      callPackage ../development/python-modules/ase { };
+  ase = if isPy27 then
+    callPackage ../development/python-modules/ase/3.17.nix { }
+  else
+    callPackage ../development/python-modules/ase { };
 
   asgi-csrf = callPackage ../development/python-modules/asgi-csrf { };
 
@@ -415,11 +410,10 @@ in
 
   astral = callPackage ../development/python-modules/astral { };
 
-  astroid =
-    if isPy3k then
-      callPackage ../development/python-modules/astroid { }
-    else
-      callPackage ../development/python-modules/astroid/1.6.nix { };
+  astroid = if isPy3k then
+    callPackage ../development/python-modules/astroid { }
+  else
+    callPackage ../development/python-modules/astroid/1.6.nix { };
 
   astropy = callPackage ../development/python-modules/astropy { };
 
@@ -815,11 +809,10 @@ in
 
   bcdoc = callPackage ../development/python-modules/bcdoc { };
 
-  bcrypt =
-    if pythonOlder "3.6" then
-      callPackage ../development/python-modules/bcrypt/3_1.nix { }
-    else
-      callPackage ../development/python-modules/bcrypt { };
+  bcrypt = if pythonOlder "3.6" then
+    callPackage ../development/python-modules/bcrypt/3_1.nix { }
+  else
+    callPackage ../development/python-modules/bcrypt { };
 
   beaker = callPackage ../development/python-modules/beaker { };
 
@@ -1035,18 +1028,16 @@ in
 
   cachelib = callPackage ../development/python-modules/cachelib { };
 
-  cachetools =
-    let
-      cachetools' = callPackage ../development/python-modules/cachetools { };
-      cachetools_2 = cachetools'.overridePythonAttrs (oldAttrs: rec {
-        version = "3.1.1";
-        src = oldAttrs.src.override {
-          inherit version;
-          sha256 = "16m69l6n6y1r1y7cklm92rr7v69ldig2n3lbl3j323w5jz7d78lf";
-        };
-      });
-    in
-    if isPy3k then cachetools' else cachetools_2;
+  cachetools = let
+    cachetools' = callPackage ../development/python-modules/cachetools { };
+    cachetools_2 = cachetools'.overridePythonAttrs (oldAttrs: rec {
+      version = "3.1.1";
+      src = oldAttrs.src.override {
+        inherit version;
+        sha256 = "16m69l6n6y1r1y7cklm92rr7v69ldig2n3lbl3j323w5jz7d78lf";
+      };
+    });
+  in if isPy3k then cachetools' else cachetools_2;
 
   cachy = callPackage ../development/python-modules/cachy { };
 
@@ -1057,17 +1048,15 @@ in
     inherit (self) python numpy boost;
   });
 
-  cairocffi =
-    if isPy3k then
-      callPackage ../development/python-modules/cairocffi { }
-    else
-      callPackage ../development/python-modules/cairocffi/0_9.nix { };
+  cairocffi = if isPy3k then
+    callPackage ../development/python-modules/cairocffi { }
+  else
+    callPackage ../development/python-modules/cairocffi/0_9.nix { };
 
-  cairosvg =
-    if isPy3k then
-      callPackage ../development/python-modules/cairosvg { }
-    else
-      callPackage ../development/python-modules/cairosvg/1_x.nix { };
+  cairosvg = if isPy3k then
+    callPackage ../development/python-modules/cairosvg { }
+  else
+    callPackage ../development/python-modules/cairosvg/1_x.nix { };
 
   caldav = callPackage ../development/python-modules/caldav { };
 
@@ -1173,11 +1162,10 @@ in
 
   cheroot = callPackage ../development/python-modules/cheroot { };
 
-  cherrypy =
-    if isPy3k then
-      callPackage ../development/python-modules/cherrypy { }
-    else
-      callPackage ../development/python-modules/cherrypy/17.nix { };
+  cherrypy = if isPy3k then
+    callPackage ../development/python-modules/cherrypy { }
+  else
+    callPackage ../development/python-modules/cherrypy/17.nix { };
 
   chevron = callPackage ../development/python-modules/chevron { };
 
@@ -1319,11 +1307,10 @@ in
 
   configobj = callPackage ../development/python-modules/configobj { };
 
-  configparser =
-    if pythonOlder "3.6" then
-      callPackage ../development/python-modules/configparser/4.nix { }
-    else
-      callPackage ../development/python-modules/configparser { };
+  configparser = if pythonOlder "3.6" then
+    callPackage ../development/python-modules/configparser/4.nix { }
+  else
+    callPackage ../development/python-modules/configparser { };
 
   configshell = callPackage ../development/python-modules/configshell { };
 
@@ -1397,17 +1384,15 @@ in
 
   cryptacular = callPackage ../development/python-modules/cryptacular { };
 
-  cryptography =
-    if isPy27 then
-      callPackage ../development/python-modules/cryptography/2.9.nix { }
-    else
-      callPackage ../development/python-modules/cryptography { };
+  cryptography = if isPy27 then
+    callPackage ../development/python-modules/cryptography/2.9.nix { }
+  else
+    callPackage ../development/python-modules/cryptography { };
 
-  cryptography_vectors =
-    if isPy27 then
-      callPackage ../development/python-modules/cryptography/vectors-2.9.nix { }
-    else
-      callPackage ../development/python-modules/cryptography/vectors.nix { };
+  cryptography_vectors = if isPy27 then
+    callPackage ../development/python-modules/cryptography/vectors-2.9.nix { }
+  else
+    callPackage ../development/python-modules/cryptography/vectors.nix { };
 
   crytic-compile = callPackage ../development/python-modules/crytic-compile { };
 
@@ -1792,11 +1777,10 @@ in
 
   dnslib = callPackage ../development/python-modules/dnslib { };
 
-  dnspython =
-    if isPy3k then
-      callPackage ../development/python-modules/dnspython { }
-    else
-      self.dnspython_1;
+  dnspython = if isPy3k then
+    callPackage ../development/python-modules/dnspython { }
+  else
+    self.dnspython_1;
 
   dnspython_1 = callPackage ../development/python-modules/dnspython/1.nix { };
 
@@ -1866,11 +1850,10 @@ in
 
   dugong = callPackage ../development/python-modules/dugong { };
 
-  dulwich =
-    if isPy3k then
-      callPackage ../development/python-modules/dulwich { }
-    else
-      callPackage ../development/python-modules/dulwich/0_19.nix { };
+  dulwich = if isPy3k then
+    callPackage ../development/python-modules/dulwich { }
+  else
+    callPackage ../development/python-modules/dulwich/0_19.nix { };
 
   dyn = callPackage ../development/python-modules/dyn { };
 
@@ -1969,7 +1952,7 @@ in
   etelemetry = callPackage ../development/python-modules/etelemetry { };
 
   etebase = callPackage ../development/python-modules/etebase { };
-
+  
   etesync = callPackage ../development/python-modules/etesync { };
 
   eth-hash = callPackage ../development/python-modules/eth-hash { };
@@ -2064,11 +2047,10 @@ in
 
   fasttext = callPackage ../development/python-modules/fasttext { };
 
-  faulthandler =
-    if !isPy3k then
-      callPackage ../development/python-modules/faulthandler { }
-    else
-      throw "faulthandler is built into ${python.executable}";
+  faulthandler = if !isPy3k then
+    callPackage ../development/python-modules/faulthandler { }
+  else
+    throw "faulthandler is built into ${python.executable}";
 
   favicon = callPackage ../development/python-modules/favicon { };
 
@@ -2390,11 +2372,10 @@ in
 
   geopandas = callPackage ../development/python-modules/geopandas { };
 
-  geopy =
-    if isPy3k then
-      callPackage ../development/python-modules/geopy { }
-    else
-      callPackage ../development/python-modules/geopy/2.nix { };
+  geopy = if isPy3k then
+    callPackage ../development/python-modules/geopy { }
+  else
+    callPackage ../development/python-modules/geopy/2.nix { };
 
   getmac = callPackage ../development/python-modules/getmac { };
 
@@ -2469,8 +2450,7 @@ in
 
   google_api_python_client =
     let google_api_python_client = callPackage ../development/python-modules/google-api-python-client { };
-    in
-    if isPy3k then
+    in if isPy3k then
       google_api_python_client
     else # Python 2.7 support was deprecated but is still needed by weboob and duplicity
       google_api_python_client.overridePythonAttrs (old: rec {
@@ -2662,11 +2642,10 @@ in
 
   grpcio-tools = callPackage ../development/python-modules/grpcio-tools { };
 
-  gsd =
-    if isPy27 then
-      callPackage ../development/python-modules/gsd/1.7.nix { }
-    else
-      callPackage ../development/python-modules/gsd { };
+  gsd = if isPy27 then
+    callPackage ../development/python-modules/gsd/1.7.nix { }
+  else
+    callPackage ../development/python-modules/gsd { };
 
   gspread = callPackage ../development/python-modules/gspread { };
 
@@ -2689,19 +2668,17 @@ in
 
   gumath = callPackage ../development/python-modules/gumath { };
 
-  gunicorn =
-    if isPy27 then
-      callPackage ../development/python-modules/gunicorn/19.nix { }
-    else
-      callPackage ../development/python-modules/gunicorn { };
+  gunicorn = if isPy27 then
+    callPackage ../development/python-modules/gunicorn/19.nix { }
+  else
+    callPackage ../development/python-modules/gunicorn { };
 
-  gurobipy =
-    if stdenv.hostPlatform.system == "x86_64-darwin" then
-      callPackage ../development/python-modules/gurobipy/darwin.nix { inherit (pkgs.darwin) cctools insert_dylib; }
-    else if stdenv.hostPlatform.system == "x86_64-linux" then
-      callPackage ../development/python-modules/gurobipy/linux.nix { }
-    else
-      throw "gurobipy not yet supported on ${stdenv.hostPlatform.system}";
+  gurobipy = if stdenv.hostPlatform.system == "x86_64-darwin" then
+    callPackage ../development/python-modules/gurobipy/darwin.nix { inherit (pkgs.darwin) cctools insert_dylib; }
+  else if stdenv.hostPlatform.system == "x86_64-linux" then
+    callPackage ../development/python-modules/gurobipy/linux.nix { }
+  else
+    throw "gurobipy not yet supported on ${stdenv.hostPlatform.system}";
 
   guzzle_sphinx_theme = callPackage ../development/python-modules/guzzle_sphinx_theme { };
 
@@ -2808,11 +2785,10 @@ in
 
   hstspreload = callPackage ../development/python-modules/hstspreload { };
 
-  html2text =
-    if isPy3k then
-      callPackage ../development/python-modules/html2text { }
-    else
-      callPackage ../development/python-modules/html2text/2018.nix { };
+  html2text = if isPy3k then
+    callPackage ../development/python-modules/html2text { }
+  else
+    callPackage ../development/python-modules/html2text/2018.nix { };
 
   html5lib = callPackage ../development/python-modules/html5lib { };
 
@@ -2842,11 +2818,10 @@ in
 
   http-parser = callPackage ../development/python-modules/http-parser { };
 
-  httpretty =
-    if isPy3k then
-      callPackage ../development/python-modules/httpretty { }
-    else
-      callPackage ../development/python-modules/httpretty/0.nix { };
+  httpretty = if isPy3k then
+    callPackage ../development/python-modules/httpretty { }
+  else
+    callPackage ../development/python-modules/httpretty/0.nix { };
 
   httpserver = callPackage ../development/python-modules/httpserver { };
 
@@ -2947,11 +2922,10 @@ in
 
   imaplib2 = callPackage ../development/python-modules/imaplib2 { };
 
-  imbalanced-learn =
-    if isPy27 then
-      callPackage ../development/python-modules/imbalanced-learn/0.4.nix { }
-    else
-      callPackage ../development/python-modules/imbalanced-learn { };
+  imbalanced-learn = if isPy27 then
+    callPackage ../development/python-modules/imbalanced-learn/0.4.nix { }
+  else
+    callPackage ../development/python-modules/imbalanced-learn { };
 
   imdbpy = callPackage ../development/python-modules/imdbpy { };
 
@@ -3036,11 +3010,10 @@ in
 
   ipydatawidgets = callPackage ../development/python-modules/ipydatawidgets { };
 
-  ipykernel =
-    if pythonOlder "3.4" then
-      callPackage ../development/python-modules/ipykernel/4.nix { }
-    else
-      callPackage ../development/python-modules/ipykernel { };
+  ipykernel = if pythonOlder "3.4" then
+    callPackage ../development/python-modules/ipykernel/4.nix { }
+  else
+    callPackage ../development/python-modules/ipykernel { };
 
   ipympl = callPackage ../development/python-modules/ipympl { };
 
@@ -3048,13 +3021,12 @@ in
 
   ipython_genutils = callPackage ../development/python-modules/ipython_genutils { };
 
-  ipython =
-    if isPy27 then
-      callPackage ../development/python-modules/ipython/5.nix { }
-    else if isPy36 then
-      callPackage ../development/python-modules/ipython/7.16.nix { }
-    else
-      callPackage ../development/python-modules/ipython { };
+  ipython = if isPy27 then
+    callPackage ../development/python-modules/ipython/5.nix { }
+  else if isPy36 then
+    callPackage ../development/python-modules/ipython/7.16.nix { }
+  else
+    callPackage ../development/python-modules/ipython { };
 
   ipyvue = callPackage ../development/python-modules/ipyvue { };
 
@@ -3108,21 +3080,19 @@ in
 
   jaraco_collections = callPackage ../development/python-modules/jaraco_collections { };
 
-  jaraco_functools =
-    if pythonOlder "3.6" then
-      callPackage ../development/python-modules/jaraco_functools/2.nix { }
-    else
-      callPackage ../development/python-modules/jaraco_functools { };
+  jaraco_functools = if pythonOlder "3.6" then
+    callPackage ../development/python-modules/jaraco_functools/2.nix { }
+  else
+    callPackage ../development/python-modules/jaraco_functools { };
 
   jaraco_itertools = callPackage ../development/python-modules/jaraco_itertools { };
 
   jaraco_logging = callPackage ../development/python-modules/jaraco_logging { };
 
-  jaraco_stream =
-    if pythonOlder "3.6" then
-      callPackage ../development/python-modules/jaraco_stream/2.nix { }
-    else
-      callPackage ../development/python-modules/jaraco_stream { };
+  jaraco_stream = if pythonOlder "3.6" then
+    callPackage ../development/python-modules/jaraco_stream/2.nix { }
+  else
+    callPackage ../development/python-modules/jaraco_stream { };
 
   jaraco_text = callPackage ../development/python-modules/jaraco_text { };
 
@@ -3228,17 +3198,15 @@ in
 
   jupyter-c-kernel = callPackage ../development/python-modules/jupyter-c-kernel { };
 
-  jupyter_client =
-    if isPy3k then
-      callPackage ../development/python-modules/jupyter_client { }
-    else
-      callPackage ../development/python-modules/jupyter_client/5.nix { };
+  jupyter_client = if isPy3k then
+    callPackage ../development/python-modules/jupyter_client { }
+  else
+    callPackage ../development/python-modules/jupyter_client/5.nix { };
 
-  jupyter_console =
-    if pythonOlder "3.5" then
-      callPackage ../development/python-modules/jupyter_console/5.nix { }
-    else
-      callPackage ../development/python-modules/jupyter_console { };
+  jupyter_console = if pythonOlder "3.5" then
+    callPackage ../development/python-modules/jupyter_console/5.nix { }
+  else
+    callPackage ../development/python-modules/jupyter_console { };
 
   jupyter_core = callPackage ../development/python-modules/jupyter_core { };
 
@@ -3305,11 +3273,10 @@ in
 
   kerberos = callPackage ../development/python-modules/kerberos { inherit (pkgs) kerberos; };
 
-  keyring =
-    if isPy3k then
-      callPackage ../development/python-modules/keyring { }
-    else
-      callPackage ../development/python-modules/keyring/2.nix { };
+  keyring = if isPy3k then
+    callPackage ../development/python-modules/keyring { }
+  else
+    callPackage ../development/python-modules/keyring/2.nix { };
 
   keyrings-alt = callPackage ../development/python-modules/keyrings-alt { };
 
@@ -3321,11 +3288,10 @@ in
 
   kitchen = callPackage ../development/python-modules/kitchen { };
 
-  kiwisolver =
-    if isPy3k then
-      callPackage ../development/python-modules/kiwisolver { }
-    else
-      callPackage ../development/python-modules/kiwisolver/1_1.nix { };
+  kiwisolver = if isPy3k then
+    callPackage ../development/python-modules/kiwisolver { }
+  else
+    callPackage ../development/python-modules/kiwisolver/1_1.nix { };
 
   klaus = callPackage ../development/python-modules/klaus { };
 
@@ -3415,11 +3381,10 @@ in
 
   libasyncns = callPackage ../development/python-modules/libasyncns { inherit (pkgs) libasyncns pkgconfig; };
 
-  libcloud =
-    if isPy27 then
-      callPackage ../development/python-modules/libcloud/2.nix { }
-    else
-      callPackage ../development/python-modules/libcloud { };
+  libcloud = if isPy27 then
+    callPackage ../development/python-modules/libcloud/2.nix { }
+  else
+    callPackage ../development/python-modules/libcloud { };
 
   libcst = callPackage ../development/python-modules/libcst { };
 
@@ -3464,17 +3429,15 @@ in
 
   libnacl = callPackage ../development/python-modules/libnacl { inherit (pkgs) libsodium; };
 
-  libnl-python = disabledIf isPy3k
-    (toPythonModule (pkgs.libnl.override {
-      pythonSupport = true;
-      inherit python;
-    })).py;
+  libnl-python = disabledIf isPy3k (toPythonModule (pkgs.libnl.override {
+    pythonSupport = true;
+    inherit python;
+  })).py;
 
-  libplist = disabledIf isPy3k
-    (toPythonModule (pkgs.libplist.override {
-      enablePython = true;
-      inherit python;
-    })).py;
+  libplist = disabledIf isPy3k (toPythonModule (pkgs.libplist.override {
+    enablePython = true;
+    inherit python;
+  })).py;
 
   libredwg = toPythonModule (pkgs.libredwg.override {
     enablePython = true;
@@ -3523,14 +3486,13 @@ in
 
   libversion = callPackage ../development/python-modules/libversion { inherit (pkgs) libversion pkgconfig; };
 
-  libvirt =
-    if isPy3k then
-      (callPackage ../development/python-modules/libvirt { inherit (pkgs) libvirt pkgconfig; })
-    else
-      (callPackage ../development/python-modules/libvirt/5.9.0.nix {
-        inherit (pkgs) pkgconfig;
-        libvirt = pkgs.libvirt_5_9_0;
-      });
+  libvirt = if isPy3k then
+    (callPackage ../development/python-modules/libvirt { inherit (pkgs) libvirt pkgconfig; })
+  else
+    (callPackage ../development/python-modules/libvirt/5.9.0.nix {
+      inherit (pkgs) pkgconfig;
+      libvirt = pkgs.libvirt_5_9_0;
+    });
 
   libxml2 = (toPythonModule (pkgs.libxml2.override {
     pythonSupport = true;
@@ -3707,11 +3669,10 @@ in
 
   markdown2 = callPackage ../development/python-modules/markdown2 { };
 
-  markdown =
-    if isPy3k then
-      callPackage ../development/python-modules/markdown { }
-    else
-      callPackage ../development/python-modules/markdown/3_1.nix { };
+  markdown = if isPy3k then
+    callPackage ../development/python-modules/markdown { }
+  else
+    callPackage ../development/python-modules/markdown/3_1.nix { };
 
   markdown-macros = callPackage ../development/python-modules/markdown-macros { };
 
@@ -3737,19 +3698,16 @@ in
 
   mathlibtools = callPackage ../development/python-modules/mathlibtools { };
 
-  matplotlib =
-    let
-      path =
-        if isPy3k then
-          ../development/python-modules/matplotlib/default.nix
-        else
-          ../development/python-modules/matplotlib/2.nix;
-    in
-    callPackage path {
-      stdenv = if stdenv.isDarwin then pkgs.clangStdenv else pkgs.stdenv;
-      inherit (pkgs.darwin.apple_sdk.frameworks) Cocoa;
-      inherit (pkgs) pkgconfig;
-    };
+  matplotlib = let
+    path = if isPy3k then
+      ../development/python-modules/matplotlib/default.nix
+    else
+      ../development/python-modules/matplotlib/2.nix;
+  in callPackage path {
+    stdenv = if stdenv.isDarwin then pkgs.clangStdenv else pkgs.stdenv;
+    inherit (pkgs.darwin.apple_sdk.frameworks) Cocoa;
+    inherit (pkgs) pkgconfig;
+  };
 
   matrix-client = callPackage ../development/python-modules/matrix-client { };
 
@@ -3801,8 +3759,7 @@ in
   meshlabxml = callPackage ../development/python-modules/meshlabxml { };
 
   meson = disabledIf (pythonOlder "3.5") (toPythonModule ((pkgs.meson.override { python3 = python; }).overrideAttrs
-    (oldAttrs: {
-      # We do not want the setup hook in Python packages because the build is performed differently.
+    (oldAttrs: { # We do not want the setup hook in Python packages because the build is performed differently.
       setupHook = null;
     })));
 
@@ -3858,11 +3815,10 @@ in
 
   mocket = callPackage ../development/python-modules/mocket { };
 
-  mock =
-    if pythonOlder "3.6" then
-      callPackage ../development/python-modules/mock/2.nix { }
-    else
-      callPackage ../development/python-modules/mock { };
+  mock = if pythonOlder "3.6" then
+    callPackage ../development/python-modules/mock/2.nix { }
+  else
+    callPackage ../development/python-modules/mock { };
 
   mockito = callPackage ../development/python-modules/mockito { };
 
@@ -3896,11 +3852,10 @@ in
 
   monty = callPackage ../development/python-modules/monty { };
 
-  more-itertools =
-    if isPy27 then
-      callPackage ../development/python-modules/more-itertools/2.7.nix { }
-    else
-      callPackage ../development/python-modules/more-itertools { };
+  more-itertools = if isPy27 then
+    callPackage ../development/python-modules/more-itertools/2.7.nix { }
+  else
+    callPackage ../development/python-modules/more-itertools { };
 
   moretools = callPackage ../development/python-modules/moretools { };
 
@@ -4000,11 +3955,10 @@ in
 
   mutag = callPackage ../development/python-modules/mutag { };
 
-  mutagen =
-    if isPy27 then
-      callPackage ../development/python-modules/mutagen/1.43.nix { }
-    else
-      callPackage ../development/python-modules/mutagen { };
+  mutagen = if isPy27 then
+    callPackage ../development/python-modules/mutagen/1.43.nix { }
+  else
+    callPackage ../development/python-modules/mutagen { };
 
   mutatormath = callPackage ../development/python-modules/mutatormath { };
 
@@ -4068,11 +4022,10 @@ in
 
   nbdime = callPackage ../development/python-modules/nbdime { };
 
-  nbformat =
-    if isPy3k then
-      callPackage ../development/python-modules/nbformat { }
-    else
-      callPackage ../development/python-modules/nbformat/2.nix { };
+  nbformat = if isPy3k then
+    callPackage ../development/python-modules/nbformat { }
+  else
+    callPackage ../development/python-modules/nbformat/2.nix { };
 
   nbmerge = callPackage ../development/python-modules/nbmerge { };
 
@@ -4106,11 +4059,10 @@ in
 
   netifaces = callPackage ../development/python-modules/netifaces { };
 
-  networkx =
-    if isPy3k then
-      callPackage ../development/python-modules/networkx { }
-    else
-      callPackage ../development/python-modules/networkx/2.2.nix { };
+  networkx = if isPy3k then
+    callPackage ../development/python-modules/networkx { }
+  else
+    callPackage ../development/python-modules/networkx/2.2.nix { };
 
   neuron-mpi = pkgs.neuron-mpi.override { inherit python; };
 
@@ -4207,11 +4159,10 @@ in
 
   nosexcover = callPackage ../development/python-modules/nosexcover { };
 
-  notebook =
-    if isPy3k then
-      callPackage ../development/python-modules/notebook { }
-    else
-      callPackage ../development/python-modules/notebook/2.nix { };
+  notebook = if isPy3k then
+    callPackage ../development/python-modules/notebook { }
+  else
+    callPackage ../development/python-modules/notebook/2.nix { };
 
   notedown = callPackage ../development/python-modules/notedown { };
 
@@ -4248,11 +4199,10 @@ in
 
   numpydoc = callPackage ../development/python-modules/numpydoc { };
 
-  numpy =
-    if pythonOlder "3.5" then
-      callPackage ../development/python-modules/numpy/1.16.nix { }
-    else
-      callPackage ../development/python-modules/numpy { };
+  numpy = if pythonOlder "3.5" then
+    callPackage ../development/python-modules/numpy/1.16.nix { }
+  else
+    callPackage ../development/python-modules/numpy { };
 
   numpy-stl = callPackage ../development/python-modules/numpy-stl { };
 
@@ -4276,11 +4226,10 @@ in
 
   oauthenticator = callPackage ../development/python-modules/oauthenticator { };
 
-  oauthlib =
-    if isPy27 then
-      callPackage ../development/python-modules/oauthlib/3.1.nix { }
-    else
-      callPackage ../development/python-modules/oauthlib { };
+  oauthlib = if isPy27 then
+    callPackage ../development/python-modules/oauthlib/3.1.nix { }
+  else
+    callPackage ../development/python-modules/oauthlib { };
 
   obfsproxy = callPackage ../development/python-modules/obfsproxy { };
 
@@ -4329,11 +4278,10 @@ in
 
   openidc-client = callPackage ../development/python-modules/openidc-client { };
 
-  openpyxl =
-    if pythonAtLeast "3.6" then
-      callPackage ../development/python-modules/openpyxl { }
-    else
-      callPackage ../development/python-modules/openpyxl/2.nix { };
+  openpyxl = if pythonAtLeast "3.6" then
+    callPackage ../development/python-modules/openpyxl { }
+  else
+    callPackage ../development/python-modules/openpyxl/2.nix { };
 
   openrazer = callPackage ../development/python-modules/openrazer/pylib.nix { };
 
@@ -4349,11 +4297,10 @@ in
 
   openwrt-luci-rpc = disabledIf (!isPy3k) (callPackage ../development/python-modules/openwrt-luci-rpc { });
 
-  opt-einsum =
-    if isPy27 then
-      callPackage ../development/python-modules/opt-einsum/2.nix { }
-    else
-      callPackage ../development/python-modules/opt-einsum { };
+  opt-einsum = if isPy27 then
+    callPackage ../development/python-modules/opt-einsum/2.nix { }
+  else
+    callPackage ../development/python-modules/opt-einsum { };
 
   optuna = callPackage ../development/python-modules/optuna { };
 
@@ -4414,11 +4361,10 @@ in
 
   pamqp = callPackage ../development/python-modules/pamqp { };
 
-  pandas =
-    if isPy3k then
-      callPackage ../development/python-modules/pandas { }
-    else
-      callPackage ../development/python-modules/pandas/2.nix { };
+  pandas = if isPy3k then
+    callPackage ../development/python-modules/pandas { }
+  else
+    callPackage ../development/python-modules/pandas/2.nix { };
 
   pandas-datareader = callPackage ../development/python-modules/pandas-datareader { };
 
@@ -4496,11 +4442,10 @@ in
 
   pathos = callPackage ../development/python-modules/pathos { };
 
-  pathpy =
-    if isPy3k then
-      callPackage ../development/python-modules/path.py { }
-    else
-      callPackage ../development/python-modules/path.py/2.nix { };
+  pathpy = if isPy3k then
+    callPackage ../development/python-modules/path.py { }
+  else
+    callPackage ../development/python-modules/path.py/2.nix { };
 
   pathspec = callPackage ../development/python-modules/pathspec { };
 
@@ -4623,18 +4568,16 @@ in
 
   pillowfight = callPackage ../development/python-modules/pillowfight { };
 
-  pillow =
-    if isPy27 then
-      callPackage ../development/python-modules/pillow/6.nix
-        {
-          inherit (pkgs) freetype libjpeg zlib libtiff libwebp tcl lcms2 tk;
-          inherit (pkgs.xorg) libX11;
-        }
-    else
-      callPackage ../development/python-modules/pillow {
-        inherit (pkgs) freetype libjpeg zlib libtiff libwebp tcl lcms2 tk;
-        inherit (pkgs.xorg) libX11;
-      };
+  pillow = if isPy27 then
+    callPackage ../development/python-modules/pillow/6.nix {
+      inherit (pkgs) freetype libjpeg zlib libtiff libwebp tcl lcms2 tk;
+      inherit (pkgs.xorg) libX11;
+    }
+  else
+    callPackage ../development/python-modules/pillow {
+      inherit (pkgs) freetype libjpeg zlib libtiff libwebp tcl lcms2 tk;
+      inherit (pkgs.xorg) libX11;
+    };
 
   pims = callPackage ../development/python-modules/pims { };
 
@@ -4774,11 +4717,10 @@ in
 
   prawcore = callPackage ../development/python-modules/prawcore { };
 
-  praw =
-    if isPy3k then
-      callPackage ../development/python-modules/praw { }
-    else
-      callPackage ../development/python-modules/praw/6.3.nix { };
+  praw = if isPy3k then
+    callPackage ../development/python-modules/praw { }
+  else
+    callPackage ../development/python-modules/praw/6.3.nix { };
 
   precis-i18n = callPackage ../development/python-modules/precis-i18n { };
 
@@ -4821,15 +4763,12 @@ in
 
   promise = callPackage ../development/python-modules/promise { };
 
-  prompt_toolkit =
-    let
-      filename =
-        if isPy3k then
-          ../development/python-modules/prompt_toolkit
-        else
-          ../development/python-modules/prompt_toolkit/1.nix;
-    in
-    callPackage filename { };
+  prompt_toolkit = let
+    filename = if isPy3k then
+      ../development/python-modules/prompt_toolkit
+    else
+      ../development/python-modules/prompt_toolkit/1.nix;
+  in callPackage filename { };
 
   property-manager = callPackage ../development/python-modules/property-manager { };
 
@@ -5061,18 +5000,15 @@ in
 
   pydispatcher = callPackage ../development/python-modules/pydispatcher { };
 
-  pydns =
-    let
-      py3 = callPackage ../development/python-modules/py3dns { };
-      py2 = callPackage ../development/python-modules/pydns { };
-    in
-    if isPy3k then py3 else py2;
+  pydns = let
+    py3 = callPackage ../development/python-modules/py3dns { };
+    py2 = callPackage ../development/python-modules/pydns { };
+  in if isPy3k then py3 else py2;
 
-  pydocstyle =
-    if isPy27 then
-      callPackage ../development/python-modules/pydocstyle/2.nix { }
-    else
-      callPackage ../development/python-modules/pydocstyle { };
+  pydocstyle = if isPy27 then
+    callPackage ../development/python-modules/pydocstyle/2.nix { }
+  else
+    callPackage ../development/python-modules/pydocstyle { };
 
   pydocumentdb = callPackage ../development/python-modules/pydocumentdb { };
 
@@ -5170,11 +5106,10 @@ in
 
   pygments-better-html = callPackage ../development/python-modules/pygments-better-html { };
 
-  pygments =
-    if isPy3k then
-      callPackage ../development/python-modules/Pygments { }
-    else
-      callPackage ../development/python-modules/Pygments/2_5.nix { };
+  pygments = if isPy3k then
+    callPackage ../development/python-modules/Pygments { }
+  else
+    callPackage ../development/python-modules/Pygments/2_5.nix { };
 
   pygments-markdown-lexer = callPackage ../development/python-modules/pygments-markdown-lexer { };
 
@@ -5211,11 +5146,10 @@ in
 
   pygtrie = callPackage ../development/python-modules/pygtrie { };
 
-  pyhamcrest =
-    if isPy3k then
-      callPackage ../development/python-modules/pyhamcrest { }
-    else
-      callPackage ../development/python-modules/pyhamcrest/1.nix { };
+  pyhamcrest = if isPy3k then
+    callPackage ../development/python-modules/pyhamcrest { }
+  else
+    callPackage ../development/python-modules/pyhamcrest/1.nix { };
 
   pyhaversion = callPackage ../development/python-modules/pyhaversion { };
 
@@ -5291,11 +5225,10 @@ in
 
   pylint-flask = callPackage ../development/python-modules/pylint-flask { };
 
-  pylint =
-    if isPy3k then
-      callPackage ../development/python-modules/pylint { }
-    else
-      callPackage ../development/python-modules/pylint/1.9.nix { };
+  pylint = if isPy3k then
+    callPackage ../development/python-modules/pylint { }
+  else
+    callPackage ../development/python-modules/pylint/1.9.nix { };
 
   pylint-plugin-utils = callPackage ../development/python-modules/pylint-plugin-utils { };
 
@@ -5389,11 +5322,10 @@ in
 
   pynzb = callPackage ../development/python-modules/pynzb { };
 
-  pyobjc =
-    if stdenv.isDarwin then
-      callPackage ../development/python-modules/pyobjc { }
-    else
-      throw "pyobjc can only be built on Mac OS";
+  pyobjc = if stdenv.isDarwin then
+    callPackage ../development/python-modules/pyobjc { }
+  else
+    throw "pyobjc can only be built on Mac OS";
 
   pyocr = callPackage ../development/python-modules/pyocr {
     tesseract = pkgs.tesseract4;
@@ -5691,22 +5623,17 @@ in
   pytest = if isPy3k then self.pytest_5 else self.pytest_4;
 
   pytest_4 = callPackage
-    ../development/python-modules/pytest/4.nix
-    {
-      # hypothesis tests require pytest that causes dependency cycle
+    ../development/python-modules/pytest/4.nix { # hypothesis tests require pytest that causes dependency cycle
       hypothesis = self.hypothesis.override { doCheck = false; };
     };
 
   pytest_5 = callPackage
-    ../development/python-modules/pytest/5.nix
-    {
-      # hypothesis tests require pytest that causes dependency cycle
+    ../development/python-modules/pytest/5.nix { # hypothesis tests require pytest that causes dependency cycle
       hypothesis = self.hypothesis.override { doCheck = false; };
     };
 
   pytest_6 =
-    callPackage ../development/python-modules/pytest {
-      # hypothesis tests require pytest that causes dependency cycle
+    callPackage ../development/python-modules/pytest { # hypothesis tests require pytest that causes dependency cycle
       hypothesis = self.hypothesis.override { doCheck = false; };
     };
 
@@ -5788,11 +5715,10 @@ in
 
   pytest-metadata = callPackage ../development/python-modules/pytest-metadata { };
 
-  pytest-mock =
-    if isPy3k then
-      callPackage ../development/python-modules/pytest-mock { }
-    else
-      callPackage ../development/python-modules/pytest-mock/2.nix { };
+  pytest-mock = if isPy3k then
+    callPackage ../development/python-modules/pytest-mock { }
+  else
+    callPackage ../development/python-modules/pytest-mock/2.nix { };
 
   pytest-mpl = callPackage ../development/python-modules/pytest-mpl { };
 
@@ -5986,9 +5912,7 @@ in
   python-nest = callPackage ../development/python-modules/python-nest { };
 
   pythonnet = callPackage
-    ../development/python-modules/pythonnet
-    {
-      # `mono >= 4.6` required to prevent crashes encountered with earlier versions.
+    ../development/python-modules/pythonnet { # `mono >= 4.6` required to prevent crashes encountered with earlier versions.
       mono = pkgs.mono4;
       inherit (pkgs) pkgconfig;
     };
@@ -6110,9 +6034,7 @@ in
   pyu2f = callPackage ../development/python-modules/pyu2f { };
 
   pyuavcan = callPackage
-    ../development/python-modules/pyuavcan
-    {
-      # this version pinpoint to anold version is necessary due to a regression
+    ../development/python-modules/pyuavcan { # this version pinpoint to anold version is necessary due to a regression
       nunavut = self.nunavut.overridePythonAttrs (old: rec {
         version = "0.2.3";
         src = old.src.override {
@@ -6173,18 +6095,16 @@ in
 
   pywinrm = callPackage ../development/python-modules/pywinrm { };
 
-  pyxattr =
-    let
-      pyxattr' = callPackage ../development/python-modules/pyxattr { };
-      pyxattr_2 = pyxattr'.overridePythonAttrs (oldAttrs: rec {
-        version = "0.6.1";
-        src = oldAttrs.src.override {
-          inherit version;
-          sha256 = "b525843f6b51036198b3b87c4773a5093d6dec57d60c18a1f269dd7059aa16e3";
-        };
-      });
-    in
-    if isPy3k then pyxattr' else pyxattr_2;
+  pyxattr = let
+    pyxattr' = callPackage ../development/python-modules/pyxattr { };
+    pyxattr_2 = pyxattr'.overridePythonAttrs (oldAttrs: rec {
+      version = "0.6.1";
+      src = oldAttrs.src.override {
+        inherit version;
+        sha256 = "b525843f6b51036198b3b87c4773a5093d6dec57d60c18a1f269dd7059aa16e3";
+      };
+    });
+  in if isPy3k then pyxattr' else pyxattr_2;
 
   pyx = callPackage ../development/python-modules/pyx { };
 
@@ -6420,7 +6340,7 @@ in
   robomachine = callPackage ../development/python-modules/robomachine { };
 
   roboschool = callPackage ../development/python-modules/roboschool {
-    inherit (pkgs) pkgconfig;# use normal pkgconfig, not the python package
+    inherit (pkgs) pkgconfig; # use normal pkgconfig, not the python package
     inherit (pkgs.qt5) qtbase;
   };
 
@@ -6472,21 +6392,19 @@ in
 
   rpmfluff = callPackage ../development/python-modules/rpmfluff { };
 
-  rpy2 =
-    if isPy3k then
-      callPackage ../development/python-modules/rpy2 { }
-    else
-      callPackage ../development/python-modules/rpy2/2.nix { };
+  rpy2 = if isPy3k then
+    callPackage ../development/python-modules/rpy2 { }
+  else
+    callPackage ../development/python-modules/rpy2/2.nix { };
 
   rpyc = callPackage ../development/python-modules/rpyc { };
 
   rq = callPackage ../development/python-modules/rq { };
 
-  rsa =
-    if isPy3k then
-      callPackage ../development/python-modules/rsa { }
-    else
-      callPackage ../development/python-modules/rsa/4_0.nix { };
+  rsa = if isPy3k then
+    callPackage ../development/python-modules/rsa { }
+  else
+    callPackage ../development/python-modules/rsa/4_0.nix { };
 
   rtmidi-python = callPackage ../development/python-modules/rtmidi-python { };
 
@@ -6572,13 +6490,11 @@ in
 
   scikitimage = callPackage ../development/python-modules/scikit-image { };
 
-  scikitlearn =
-    let args = { inherit (pkgs) gfortran glibcLocales; };
-    in
-    if isPy3k then
-      callPackage ../development/python-modules/scikitlearn args
-    else
-      callPackage ../development/python-modules/scikitlearn/0.20.nix args;
+  scikitlearn = let args = { inherit (pkgs) gfortran glibcLocales; };
+  in if isPy3k then
+    callPackage ../development/python-modules/scikitlearn args
+  else
+    callPackage ../development/python-modules/scikitlearn/0.20.nix args;
 
   scikit-optimize = callPackage ../development/python-modules/scikit-optimize { };
 
@@ -6606,18 +6522,16 @@ in
     disabled = !isPy3k;
   });
 
-  scipy =
-    let
-      scipy_ = callPackage ../development/python-modules/scipy { };
-      scipy_1_2 = scipy_.overridePythonAttrs (oldAttrs: rec {
-        version = "1.2.2";
-        src = oldAttrs.src.override {
-          inherit version;
-          sha256 = "a4331e0b8dab1ff75d2c67b5158a8bb9a83c799d7140094dda936d876c7cfbb1";
-        };
-      });
-    in
-    if pythonOlder "3.5" then scipy_1_2 else scipy_;
+  scipy = let
+    scipy_ = callPackage ../development/python-modules/scipy { };
+    scipy_1_2 = scipy_.overridePythonAttrs (oldAttrs: rec {
+      version = "1.2.2";
+      src = oldAttrs.src.override {
+        inherit version;
+        sha256 = "a4331e0b8dab1ff75d2c67b5158a8bb9a83c799d7140094dda936d876c7cfbb1";
+      };
+    });
+  in if pythonOlder "3.5" then scipy_1_2 else scipy_;
 
   scour = callPackage ../development/python-modules/scour { };
 
@@ -6641,21 +6555,19 @@ in
 
   sdnotify = callPackage ../development/python-modules/sdnotify { };
 
-  seaborn =
-    if isPy3k then
-      callPackage ../development/python-modules/seaborn { }
-    else
-      callPackage ../development/python-modules/seaborn/0.9.1.nix { };
+  seaborn = if isPy3k then
+    callPackage ../development/python-modules/seaborn { }
+  else
+    callPackage ../development/python-modules/seaborn/0.9.1.nix { };
 
   seabreeze = callPackage ../development/python-modules/seabreeze { };
 
   secp256k1 = callPackage ../development/python-modules/secp256k1 { inherit (pkgs) secp256k1 pkgconfig; };
 
-  secretstorage =
-    if isPy3k then
-      callPackage ../development/python-modules/secretstorage { }
-    else
-      callPackage ../development/python-modules/secretstorage/2.nix { };
+  secretstorage = if isPy3k then
+    callPackage ../development/python-modules/secretstorage { }
+  else
+    callPackage ../development/python-modules/secretstorage/2.nix { };
 
   secure = callPackage ../development/python-modules/secure { };
 
@@ -6899,11 +6811,10 @@ in
 
   soundfile = callPackage ../development/python-modules/soundfile { };
 
-  soupsieve =
-    if isPy3k then
-      callPackage ../development/python-modules/soupsieve { }
-    else
-      callPackage ../development/python-modules/soupsieve/1.nix { };
+  soupsieve = if isPy3k then
+    callPackage ../development/python-modules/soupsieve { }
+  else
+    callPackage ../development/python-modules/soupsieve/1.nix { };
 
   spacy = callPackage ../development/python-modules/spacy { };
 
@@ -6966,17 +6877,15 @@ in
     texLive = pkgs.texlive.combine { inherit (pkgs.texlive) scheme-small standalone pgfplots; };
   };
 
-  sphinxcontrib-websupport =
-    if isPy3k then
-      callPackage ../development/python-modules/sphinxcontrib-websupport { }
-    else
-      callPackage ../development/python-modules/sphinxcontrib-websupport/1_1.nix { };
+  sphinxcontrib-websupport = if isPy3k then
+    callPackage ../development/python-modules/sphinxcontrib-websupport { }
+  else
+    callPackage ../development/python-modules/sphinxcontrib-websupport/1_1.nix { };
 
-  sphinx =
-    if isPy3k then
-      callPackage ../development/python-modules/sphinx { }
-    else
-      callPackage ../development/python-modules/sphinx/2.nix { };
+  sphinx = if isPy3k then
+    callPackage ../development/python-modules/sphinx { }
+  else
+    callPackage ../development/python-modules/sphinx/2.nix { };
 
   sphinx-argparse = callPackage ../development/python-modules/sphinx-argparse { };
 
@@ -7150,11 +7059,10 @@ in
 
   symengine = callPackage ../development/python-modules/symengine { symengine = pkgs.symengine; };
 
-  sympy =
-    if isPy3k then
-      callPackage ../development/python-modules/sympy { }
-    else
-      callPackage ../development/python-modules/sympy/1_5.nix { };
+  sympy = if isPy3k then
+    callPackage ../development/python-modules/sympy { }
+  else
+    callPackage ../development/python-modules/sympy/1_5.nix { };
 
   systemd = callPackage ../development/python-modules/systemd { inherit (pkgs) pkgconfig systemd; };
 
@@ -7162,11 +7070,10 @@ in
 
   tableaudocumentapi = callPackage ../development/python-modules/tableaudocumentapi { };
 
-  tables =
-    if isPy3k then
-      callPackage ../development/python-modules/tables { hdf5 = pkgs.hdf5.override { zlib = pkgs.zlib; }; }
-    else
-      callPackage ../development/python-modules/tables/3.5.nix { hdf5 = pkgs.hdf5.override { zlib = pkgs.zlib; }; };
+  tables = if isPy3k then
+    callPackage ../development/python-modules/tables { hdf5 = pkgs.hdf5.override { zlib = pkgs.zlib; }; }
+  else
+    callPackage ../development/python-modules/tables/3.5.nix { hdf5 = pkgs.hdf5.override { zlib = pkgs.zlib; }; };
 
   tablib = callPackage ../development/python-modules/tablib { };
 
@@ -7333,11 +7240,9 @@ in
 
   thumborPexif = callPackage ../development/python-modules/thumborpexif { };
 
-  tkinter =
-    let
-      py = python.override { x11Support = true; };
-    in
-    callPackage ../development/python-modules/tkinter { py = py; };
+  tkinter = let
+    py = python.override{x11Support=true;};
+  in callPackage ../development/python-modules/tkinter { py = py; };
 
   tidylib = callPackage ../development/python-modules/pytidylib { };
 
@@ -7391,11 +7296,10 @@ in
 
   tomlkit = callPackage ../development/python-modules/tomlkit { };
 
-  toolz =
-    if isPy3k then
-      callPackage ../development/python-modules/toolz { }
-    else
-      callPackage ../development/python-modules/toolz/2.nix { };
+  toolz = if isPy3k then
+    callPackage ../development/python-modules/toolz { }
+  else
+    callPackage ../development/python-modules/toolz/2.nix { };
 
   toposort = callPackage ../development/python-modules/toposort { };
 
@@ -7405,11 +7309,10 @@ in
 
   torchvision = callPackage ../development/python-modules/torchvision { };
 
-  tornado =
-    if isPy3k then
-      callPackage ../development/python-modules/tornado { }
-    else
-      callPackage ../development/python-modules/tornado/5.nix { };
+  tornado = if isPy3k then
+    callPackage ../development/python-modules/tornado { }
+  else
+    callPackage ../development/python-modules/tornado/5.nix { };
 
   # Used by circus and grab-site, 2020-08-29
   tornado_4 = callPackage ../development/python-modules/tornado/4.nix { };
@@ -7554,11 +7457,10 @@ in
 
   ufoprocessor = callPackage ../development/python-modules/ufoprocessor { };
 
-  ujson =
-    if isPy27 then
-      callPackage ../development/python-modules/ujson/2.nix { }
-    else
-      callPackage ../development/python-modules/ujson { };
+  ujson = if isPy27 then
+    callPackage ../development/python-modules/ujson/2.nix { }
+  else
+    callPackage ../development/python-modules/ujson { };
 
   ukpostcodeparser = callPackage ../development/python-modules/ukpostcodeparser { };
 
@@ -7835,11 +7737,10 @@ in
 
   WSME = callPackage ../development/python-modules/WSME { };
 
-  wsproto =
-    if (pythonAtLeast "3.6") then
-      callPackage ../development/python-modules/wsproto { }
-    else
-      callPackage ../development/python-modules/wsproto/0.14.nix { };
+  wsproto = if (pythonAtLeast "3.6") then
+    callPackage ../development/python-modules/wsproto { }
+  else
+    callPackage ../development/python-modules/wsproto/0.14.nix { };
 
   wtforms = callPackage ../development/python-modules/wtforms { };
 
@@ -8054,11 +7955,10 @@ in
 
   zipfile36 = callPackage ../development/python-modules/zipfile36 { };
 
-  zipp =
-    if pythonOlder "3.6" then
-      callPackage ../development/python-modules/zipp/1.nix { }
-    else
-      callPackage ../development/python-modules/zipp { };
+  zipp = if pythonOlder "3.6" then
+    callPackage ../development/python-modules/zipp/1.nix { }
+  else
+    callPackage ../development/python-modules/zipp { };
 
   zipstream = callPackage ../development/python-modules/zipstream { };
 
