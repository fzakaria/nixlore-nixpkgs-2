From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] fetchPythonRequirements: init
Date: Sat, 01 May 2021 19:25:05 +0000
Message-ID: <121425.patch.a89548d7a1f5@nixpkgs.nixlore.dev>
In-Reply-To: <121425@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425/commits/a89548d7a1f5f09644def626ce7f41b71e84cb8d
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/default.nix           |   1 +
 .../python/fetch-python-requirements.nix      | 127 ++++++++++++++++++
 .../python/filter-pypi-responses.py           |  62 +++++++++
 pkgs/top-level/python-packages.nix            |   6 +
 4 files changed, 196 insertions(+)
 create mode 100644 pkgs/development/interpreters/python/fetch-python-requirements.nix
 create mode 100644 pkgs/development/interpreters/python/filter-pypi-responses.py

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index d74e017d8307..673e622b9615 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -40,6 +40,7 @@ with pkgs;
               isPy27 isPy35 isPy36 isPy37 isPy38 isPy39 isPy3k isPyPy pythonAtLeast pythonOlder
               python bootstrapped-pip buildPythonPackage buildPythonApplication
               fetchPypi
+              fetchPythonRequirements
               hasPythonModule requiredPythonModules makePythonPath disabledIf
               toPythonModule toPythonApplication
               buildSetupcfg
diff --git a/pkgs/development/interpreters/python/fetch-python-requirements.nix b/pkgs/development/interpreters/python/fetch-python-requirements.nix
new file mode 100644
index 000000000000..29bee22f4123
--- /dev/null
+++ b/pkgs/development/interpreters/python/fetch-python-requirements.nix
@@ -0,0 +1,127 @@
+# fetchPythonRequirements downlaods python packages specified by a list of
+# pip-style python requirements
+# It also requires a maximum date 'maxDate' being specified.
+# The result will be as if `pip download` would have been executed
+# at the point in time specified by maxDate.
+# This is ensured by putting pip behind a local proxy filtering the
+# api responses from pypi.org to only contain files for which the
+# release date is lower than the specified maxDate.
+
+{
+  # this specifies the python version for which the packages should be downloaded
+  python,
+}:
+
+{
+  lib
+, cacert
+, curl
+, stdenv
+, buildPackages
+, python3
+, ...
+}:
+let
+
+  # we use mitmproxy to filter the pypi responses
+  pythonWithMitmproxy = python3.withPackages (ps: [ ps.mitmproxy ps.python-dateutil ]);
+
+  fetchPythonRequirements = {
+    maxDate,        # maximum release date for packages
+    outputHash,     # hash for the fixed output derivation
+    requirements,   # list of strings of specs
+
+    pipFlags ? [],
+  }:
+    let
+      pythonAttrName = lib.stringAsChars (x: if x == "." then "" else x) python.libPrefix;
+
+      # We need to execute pip from the python version for which we want to download packages.
+      # Pip accepts '--python-version', but this works only for wheel packages.
+      pythonPip = buildPackages."${pythonAttrName}".withPackages (ps: [
+        ps.pip
+        ps.setuptools
+        ps.pkgconfig
+      ]);
+
+      # Normalize package names:
+      #   "Example_Package[extra]" -> "example-package"
+      normalizedNames = map (req:
+        lib.toLower (lib.replaceStrings [ "_" ] [ "-" ] (lib.elemAt (lib.splitString "[" req) 0))
+      ) requirements;
+
+      # fixed output derivation containing packages,
+      # each being symlinked from it's normalized name
+      # Example:
+      #   "$out/werkzeug" will point to "$out/Werkzeug-0.14.1-py2.py3-none-any.whl"
+      self = stdenv.mkDerivation {
+
+        name = "multiple-pypi-packages";
+
+        outputHashMode = "recursive";
+        outputHashAlgo = "sha256";
+        inherit outputHash;
+
+        nativeBuildInputs = with python3.pkgs; [ pythonWithMitmproxy pythonPip curl cacert ];
+
+        phases = [ "buildPhase" ];
+
+        buildPhase = ''
+          # the script.py will read this date
+          export MAX_DATE=${maxDate}
+          pretty=$(python -c 'import os; import dateutil.parser; print(dateutil.parser.parse(os.getenv("MAX_DATE")))')
+          echo "selected maximum release date for python packages: $pretty"
+
+          # find free port for proxy
+          proxyPort=$(python -c '\
+          import socket
+          s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
+          s.bind(("", 0))
+          print(s.getsockname()[1])
+          s.close()')
+
+          # start proxy to filter pypi responses
+          # mitmproxy wants HOME set
+          # mitmdump == mitmproxy without GUI
+          HOME=$(pwd) mitmdump \
+            --listen-port "$proxyPort" \
+            --ignore-hosts '.*files.pythonhosted.org.*'\
+            --script ${./filter-pypi-responses.py} &
+
+          # wait for proxy to come up
+          while sleep 0.5; do
+            timeout 5 curl --proxy http://localhost:$proxyPort http://pypi.org 2>/dev/null && break
+          done
+
+          mkdir $out
+
+          # make pip query pypi through the filtering proxy
+          ${pythonPip}/bin/pip download \
+            --no-cache \
+            --dest $out \
+            --proxy http://localhost:$proxyPort \
+            --trusted-host pypi.org \
+            --trusted-host files.pythonhosted.org \
+            ${lib.concatStringsSep " " pipFlags} \
+            "${lib.concatStringsSep "\" \"" requirements}"
+
+          # create symlinks to allow files being referenced via their normalized package names
+          cd $out
+          for f in $(ls $out); do
+            if [[ "$f" == *.whl ]]; then
+              pname=$(echo "$f" | cut -d "-" -f 1 | sed 's/_/-/' | sed 's/\(.*\)/\L\1/')
+            else
+              pname=''${f%-*}
+            fi
+            echo "linking $pname to $f"
+            ln -s "$f" "$pname"
+          done
+
+        '';
+      };
+    in self;
+in
+
+fetchPythonRequirements
+
+
diff --git a/pkgs/development/interpreters/python/filter-pypi-responses.py b/pkgs/development/interpreters/python/filter-pypi-responses.py
new file mode 100644
index 000000000000..8c32c246dac6
--- /dev/null
+++ b/pkgs/development/interpreters/python/filter-pypi-responses.py
@@ -0,0 +1,62 @@
+"""
+This script is part of fetchPythonRequirements
+It is meant to be used with mitmproxy via `--script`
+It will filter api repsonses from the pypi.org api (used by pip),
+to only contain files with release date < MAX_DATE
+
+For retrieving the release dates for files, it uses the pypi.org json api
+It has to do one extra api request for each queried package name
+"""
+import json
+import os
+import re
+from urllib import request
+import dateutil.parser
+
+from mitmproxy import http
+
+
+def get_files_to_hide(pname, max_ts):
+    """
+    Query the pypi json api to get timestamps for all release files of the given pname.
+    return all file names which are newer than the given timestamp
+    """
+    url = f"https://pypi.org/pypi/{pname}/json"
+    with request.urlopen(url) as f:
+        resp = json.load(f)
+    files = []
+    for ver, releases in resp['releases'].items():
+        for release in releases:
+            ts = dateutil.parser.parse(release['upload_time']).timestamp()
+            if ts > max_ts:
+                files.append(release['filename'])
+    return files
+
+
+# accept unix timestamp or human readable format
+try:
+    max_ts = int(os.getenv("MAX_DATE"))
+except ValueError:
+    max_date = dateutil.parser.parse(os.getenv("MAX_DATE"))
+    max_ts = max_date.timestamp()
+
+
+def response(flow: http.HTTPFlow) -> None:
+    if not "/simple/" in flow.request.url:
+        return
+    pname = flow.request.url.strip('/').split('/')[-1]
+    badFiles = get_files_to_hide(pname, max_ts)
+    html = flow.response.text
+    for fname in badFiles:
+        if fname not in html:
+            continue
+        pattern = rf'<a href="https://files.pythonhosted.org/packages/../../[\d\w]+/{fname}#sha256=[\d\w]+".*>{fname}</a>'
+        html_new = re.sub(pattern, "", html)
+        if html == html_new:
+            raise Exception(
+                f"Removing file {fname} from pypi response failed.\n"
+                f"Check the regex in {__file__}"
+                f"html document: \n{html}")
+        html = html_new
+    flow.response.text = html
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ec7afc633ea4..a2dc78cc6bac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -58,6 +58,11 @@ let
 
   fetchPypi = callPackage ../development/interpreters/python/fetchpypi.nix {};
 
+  fetchPythonRequirements =
+    callPackage (import ../development/interpreters/python/fetch-python-requirements.nix {
+      inherit python;
+    }) {};
+
   # Check whether a derivation provides a Python module.
   hasPythonModule = drv: drv?pythonModule && drv.pythonModule == python;
 
@@ -107,6 +112,7 @@ in {
   inherit (python.passthru) isPy27 isPy35 isPy36 isPy37 isPy38 isPy39 isPy3k isPyPy pythonAtLeast pythonOlder;
   inherit python bootstrapped-pip buildPythonPackage buildPythonApplication;
   inherit fetchPypi;
+  inherit fetchPythonRequirements;
   inherit hasPythonModule requiredPythonModules makePythonPath disabled disabledIf;
   inherit toPythonModule toPythonApplication;
   inherit buildSetupcfg;
