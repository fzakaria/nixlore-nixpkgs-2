From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.localstack-ext: init at 1.0.4
Date: Wed, 24 Aug 2022 05:06:03 +0000
Message-ID: <188118.patch.c9c440fac549@nixpkgs.nixlore.dev>
In-Reply-To: <188118@nixpkgs.nixlore.dev>
References: <188118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188118/commits/c9c440fac5495f3e7e66c5fe18e5b24e1863c02a
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/localstack-ext/default.nix | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/localstack-ext/default.nix

diff --git a/pkgs/development/python-modules/localstack-ext/default.nix b/pkgs/development/python-modules/localstack-ext/default.nix
new file mode 100644
index 000000000000..6ccef341fadf
--- /dev/null
+++ b/pkgs/development/python-modules/localstack-ext/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, dill
+, dnslib
+, dnspython
+, plux
+, pyaes
+, python-jose
+, requests
+, tabulate
+}:
+
+buildPythonPackage rec {
+  pname = "localstack-ext";
+  version = "1.0.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-YNj4V/mv8gn+TEPBejgyMIuSXYmIXNjk5xruyVbf1qA=";
+  };
+
+  postPatch = ''
+    # Avoid circular dependency
+    sed -i '/localstack>=/d' setup.cfg
+
+    # Pip is unable to resolve attr logic, so it will emit version as 0.0.0
+    substituteInPlace setup.cfg \
+      --replace "version = attr: localstack_ext.__version__" "version = ${version}"
+    cat setup.cfg
+
+    substituteInPlace setup.cfg \
+      --replace "dill==0.3.2" "dill~=0.3.0" \
+      --replace "requests>=2.20.0,<2.26" "requests~=2.20"
+  '';
+
+  propagatedBuildInputs = [
+    dill
+    dnslib
+    dnspython
+    plux
+    pyaes
+    python-jose
+    requests
+    tabulate
+  ];
+
+  pythonImportsCheck = [ "localstack_ext" ];
+
+  # No tests in repo
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Extensions for LocalStack";
+    homepage = "https://github.com/localstack/localstack";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jonringer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8734ce09c501..5faf88c02e2e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5284,6 +5284,8 @@ in {
 
   localstack-client = callPackage ../development/python-modules/localstack-client { };
 
+  localstack-ext = callPackage ../development/python-modules/localstack-ext { };
+
   localzone = callPackage ../development/python-modules/localzone { };
 
   locationsharinglib = callPackage ../development/python-modules/locationsharinglib { };
