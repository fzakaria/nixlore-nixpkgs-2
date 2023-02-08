From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] pythonPackages.promnesia: init at 1.1.20230129
Date: Wed, 08 Feb 2023 01:38:35 +0000
Message-ID: <215228.patch.a96c7c56daa6@nixpkgs.nixlore.dev>
In-Reply-To: <215228@nixpkgs.nixlore.dev>
References: <215228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215228/commits/a96c7c56daa6d444c36bc3b0a1e18b8cd171fc43
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/promnesia/default.nix      | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/promnesia/default.nix

diff --git a/pkgs/development/python-modules/promnesia/default.nix b/pkgs/development/python-modules/promnesia/default.nix
new file mode 100644
index 000000000000..ccbbdf07f7b4
--- /dev/null
+++ b/pkgs/development/python-modules/promnesia/default.nix
@@ -0,0 +1,69 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, beautifulsoup4
+, cachew
+, fastapi
+, HPI 
+, httptools
+, logzero
+, lxml
+, mistletoe
+, more-itertools
+, mypy
+, orgparse
+, pytz 
+, setuptools
+, setuptools-scm
+, sqlcipher3
+, tzlocal
+, urlextract
+, uvicorn
+, uvloop 
+, watchfiles
+, websockets
+}:
+
+buildPythonPackage rec {
+  pname = "promnesia";
+  version = "1.1.20230129";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-T6sayrPkz8I0u11ZvFbkDdOyVodbaTVkRzLib5lMX+Q=";
+  };
+
+  nativeBuildInputs = [ setuptools-scm ];
+
+  propagatedBuildInputs = [
+    beautifulsoup4
+    cachew
+    fastapi
+    HPI
+    httptools
+    logzero
+    lxml
+    mistletoe
+    more-itertools
+    mypy
+    orgparse
+    pytz
+    setuptools
+    sqlcipher3
+    tzlocal
+    urlextract
+    uvicorn
+    uvloop
+    watchfiles
+    websockets
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/karlicoss/promnesia";
+    description = "Another piece of your extended mind";
+    license = licenses.mit;
+    maintainers = with maintainers; [ qbit ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ca58bf0c5b64..09a3046fbf71 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7553,6 +7553,8 @@ self: super: with self; {
 
   promise = callPackage ../development/python-modules/promise { };
 
+  promnesia = callPackage ../development/python-modules/promnesia { };
+
   prompt-toolkit = callPackage ../development/python-modules/prompt-toolkit { };
 
   property-manager = callPackage ../development/python-modules/property-manager { };
