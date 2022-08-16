From: "Cserna Zsolt" <cserna.zsolt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pykrb5: init at 0.4.0
Date: Tue, 16 Aug 2022 06:23:46 +0000
Message-ID: <186903.patch.40ac33d2a4d6@nixpkgs.nixlore.dev>
In-Reply-To: <186903@nixpkgs.nixlore.dev>
References: <186903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186903/commits/40ac33d2a4d69516f725b06d35c5d1e47a349669
X-GitHub-Login: csernazs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add pykrb5 python package from https://pypi.org/project/krb5/.

It is required for pyspnego to work correctly, the `krb5` dependency
specified for pyspnego was wrong, it refers to the krb5 derivation which
represents the C library and the toolchain (like kinit, klist...), however
in pyspnego it runs `import krb5` which fails.

pykerberos has been updated as it needs the krb5 C library, and adding
`krb5` with this commit shadows it.
---
 maintainers/maintainer-list.nix               |  6 +++++
 .../python-modules/pykrb5/default.nix         | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/pykrb5/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0de9af111070..829e38cb6c62 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3146,6 +3146,12 @@
     githubId = 6297001;
     name = "Jona Stubbe";
   };
+  csernazs = {
+    email = "cserna.zsolt@gmail.com";
+    github = "csernazs";
+    githubId = 1304175;
+    name = "Zsolt Cserna";
+  };
   csingley = {
     email = "csingley@gmail.com";
     github = "csingley";
diff --git a/pkgs/development/python-modules/pykrb5/default.nix b/pkgs/development/python-modules/pykrb5/default.nix
new file mode 100644
index 000000000000..248b5d31b2a3
--- /dev/null
+++ b/pkgs/development/python-modules/pykrb5/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchPypi, buildPythonPackage, krb5, cython, pytestCheckHook, k5test, which }:
+
+buildPythonPackage rec {
+  pname = "krb5";
+  version = "0.4.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-brDpHgRNN8s0yEuDExD0pIlR8pAtTrtluXy6xf8bImQ=";
+  };
+
+  nativeBuildInputs = [
+    krb5.dev # for krb5-config
+  ];
+
+  buildInputs = [ cython ];
+  checkInputs = [ pytestCheckHook k5test which ];
+
+  meta = with lib; {
+    description = "Kerberos API bindings for Python";
+    license     = licenses.mit;
+    homepage    = "https://github.com/jborean93/pykrb5";
+    maintainers = with maintainers; [ csernazs ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e3cc34d1e9bc..fe5782a1fe8f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7279,6 +7279,8 @@ self: super: with self; {
 
   pykrakenapi = callPackage ../development/python-modules/pykrakenapi { };
 
+  pykrb5  = callPackage ../development/python-modules/pykrb5 { };
+
   pylddwrap = callPackage ../development/python-modules/pylddwrap { };
 
   pyngrok = callPackage ../development/python-modules/pyngrok { };
