From: "Otto Sabart" <seberm@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] whoogle-search: init at 0.8.2
Date: Mon, 04 Apr 2022 22:44:51 +0000
Message-ID: <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
In-Reply-To: <167249@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249/commits/1a6070c9684907870d30a3fa94a5ca285848ba97
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/whoogle-search/default.nix     | 78 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/applications/networking/whoogle-search/default.nix

diff --git a/pkgs/applications/networking/whoogle-search/default.nix b/pkgs/applications/networking/whoogle-search/default.nix
new file mode 100644
index 000000000000..c94095577f07
--- /dev/null
+++ b/pkgs/applications/networking/whoogle-search/default.nix
@@ -0,0 +1,78 @@
+{ lib
+, python3
+, fetchPypi
+, nixosTests
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "whoogle-search";
+  version = "0.8.2";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-r/DrI1xugKU3pxTA/5h2Oo9ubyVngZSVQmswbqOq3uQ=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    setuptools
+    attrs
+    brotli
+    cachelib
+    certifi
+    certifi
+    chardet
+    click
+    idna
+    itsdangerous
+    jinja2
+    markupsafe
+    more-itertools
+    packaging
+    pluggy
+    pycparser
+    pyopenssl
+    pyparsing
+    pysocks
+    python-dateutil
+    soupsieve
+    wcwidth
+    werkzeug
+    python-dotenv
+    beautifulsoup4
+    cssutils
+    cryptography
+    defusedxml
+    flask
+    python-dotenv
+    requests
+    stem
+    waitress
+  ];
+
+  pythonRemoveDeps = [
+    "pytest"
+    "pycodestyle"
+  ];
+
+  postInstall = ''
+    mv $out/${python3.sitePackages}/app/static $out/${python3.sitePackages}/app/static_runtime
+
+    # FIXME: Is it possible to specify dataDir from service configuration here?
+    ln -s /var/lib/whoogle-search/static $out/${python3.sitePackages}/app/static
+  '';
+
+  # Require network
+  doCheck = false;
+
+  passthru.tests = {
+    inherit (nixosTests) whoogle-search;
+  };
+
+  meta = {
+    homepage = "https://github.com/benbusby/whoogle-search";
+    description = "A self-hosted, ad-free, privacy-respecting metasearch engine";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ seberm ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26e76899a0df..6cf6702f8cdc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40752,6 +40752,8 @@ with pkgs;
 
   wifi-password = callPackage ../os-specific/darwin/wifi-password { };
 
+  whoogle-search = callPackage ../applications/networking/whoogle-search { };
+
   qubes-core-vchan-xen = callPackage ../applications/qubes/qubes-core-vchan-xen { };
 
   coz = callPackage ../development/tools/analysis/coz { };
