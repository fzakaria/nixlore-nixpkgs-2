From: =?utf-8?q?Niels_Kristian_Lysh=C3=B8j_Jensen?= <n@nk.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] proton-client: init at 0.5.1
Date: Mon, 05 Jul 2021 15:45:14 +0000
Message-ID: <129333.patch.222cf14d9c3c@nixpkgs.nixlore.dev>
In-Reply-To: <129333@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333/commits/222cf14d9c3c4f10d191abefea7663f766c7ba33
X-GitHub-Login: NKJe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/proton-client/default.nix  | 45 +++++++++++++++++++
 .../proton-client/openssl-path.patch          | 27 +++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/proton-client/default.nix
 create mode 100644 pkgs/development/python-modules/proton-client/openssl-path.patch

diff --git a/pkgs/development/python-modules/proton-client/default.nix b/pkgs/development/python-modules/proton-client/default.nix
new file mode 100644
index 000000000000..73284411fadd
--- /dev/null
+++ b/pkgs/development/python-modules/proton-client/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, isPy27
+, fetchFromGitHub
+, substituteAll
+, openssl
+, stdenv
+, requests
+, bcrypt
+, python-gnupg
+, pyopenssl
+}:
+
+buildPythonPackage rec {
+  pname = "proton-client";
+  version = "0.5.1";
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "ProtonMail";
+    repo = "proton-python-client";
+    rev = version;
+    sha256 = "1wm73c9dr5cmw7gm8w36byvaqvhzb6ybvb4g4kx9j1l39h28zdpz";
+  };
+
+  patches = [
+    # Patches the openssl library path where openssl is loaded
+    (substituteAll {
+      src = ./openssl-path.patch;
+      openssl = openssl.out;
+      ext = stdenv.hostPlatform.extensions.sharedLibrary;
+    })
+  ];
+
+  propagatedBuildInputs = [ requests bcrypt python-gnupg pyopenssl ];
+
+  pythonImportsCheck = [ "proton.api" ];
+
+  meta = with lib; {
+    description = "Proton API Python Client";
+    homepage = "https://github.com/ProtonMail/proton-python-client";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ nkje ];
+  };
+}
diff --git a/pkgs/development/python-modules/proton-client/openssl-path.patch b/pkgs/development/python-modules/proton-client/openssl-path.patch
new file mode 100644
index 000000000000..9e6593ee3fb4
--- /dev/null
+++ b/pkgs/development/python-modules/proton-client/openssl-path.patch
@@ -0,0 +1,27 @@
+--- a/proton/srp/_ctsrp.py
++++ b/proton/srp/_ctsrp.py
+@@ -24,22 +24,14 @@
+ dlls = list()
+ 
+ platform = sys.platform
+-if platform == 'darwin':
+-    dlls.append(ctypes.cdll.LoadLibrary('libssl.dylib'))
+-elif 'win' in platform:
++if 'win' in platform:
+     for d in ('libeay32.dll', 'libssl32.dll', 'ssleay32.dll'):
+         try:
+             dlls.append(ctypes.cdll.LoadLibrary(d))
+         except Exception:
+             pass
+ else:
+-    try:
+-        dlls.append(ctypes.cdll.LoadLibrary('libssl.so.10'))
+-    except OSError:
+-        try:
+-            dlls.append(ctypes.cdll.LoadLibrary('libssl.so.1.0.0'))
+-        except OSError:
+-            dlls.append(ctypes.cdll.LoadLibrary('libssl.so'))
++    dlls.append(ctypes.cdll.LoadLibrary('@openssl@/lib/libssl@ext@'))
+ 
+ 
+ class BIGNUM_Struct(ctypes.Structure):
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78db6b3db5c9..13d7435c6d35 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5589,6 +5589,8 @@ in {
 
   protobuf3-to-dict = callPackage ../development/python-modules/protobuf3-to-dict { };
 
+  proton-client = callPackage ../development/python-modules/proton-client { };
+
   prov = callPackage ../development/python-modules/prov { };
 
   prox-tv = callPackage ../development/python-modules/prox-tv { };
