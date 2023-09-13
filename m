From: "mib" <mib@mib.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pynitrokey: init at 0.4.38
Date: Wed, 13 Sep 2023 10:34:18 +0000
Message-ID: <254924.patch.8df5d9a036d7@nixpkgs.nixlore.dev>
In-Reply-To: <254924@nixpkgs.nixlore.dev>
References: <254924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254924/commits/8df5d9a036d735ebfa8892962c0161c67788e427
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pynitrokey/default.nix     | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/pynitrokey/default.nix

diff --git a/pkgs/development/python-modules/pynitrokey/default.nix b/pkgs/development/python-modules/pynitrokey/default.nix
new file mode 100644
index 000000000000..8b096e751e49
--- /dev/null
+++ b/pkgs/development/python-modules/pynitrokey/default.nix
@@ -0,0 +1,78 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonRelaxDepsHook
+, certifi
+, cffi
+, click
+, click-aliases
+, cryptography
+, ecdsa
+, frozendict
+, fido2
+, intelhex
+, nkdfu
+, nrfutil
+, python-dateutil
+, pyusb
+, requests
+, semver
+, spsdk
+, tqdm
+, urllib3
+, tlv8
+, typing-extensions
+}:
+buildPythonPackage rec {
+  pname = "pynitrokey";
+  version = "0.4.38";
+  format = "flit";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-8TMDbkRyTkzULrBeO0SL/WXB240LD/iZLigE/zPum2A=";
+  };
+
+  propagatedBuildInputs = [
+    certifi
+    cffi
+    click
+    click-aliases
+    cryptography
+    ecdsa
+    frozendict
+    fido2
+    intelhex
+    nkdfu
+    nrfutil
+    python-dateutil
+    pyusb
+    requests
+    semver
+    spsdk
+    tqdm
+    urllib3
+    tlv8
+    typing-extensions
+  ];
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "cryptography"
+    "protobuf"
+    "python-dateutil"
+    "spsdk"
+    "typing_extensions"
+  ];
+
+  meta = with lib; {
+    description = "Python Library for Nitrokey devices";
+    homepage = "https://github.com/Nitrokey/pynitrokey";
+    license = with licenses; [ asl20 mit ];
+    maintainers = with maintainers; [ mib ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6520b1af451..c8a162e51dd6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1229,6 +1229,8 @@ self: super: with self; {
 
   pulumi-random = pkgs.pulumiPackages.pulumi-random.sdks.python;
 
+  pynitrokey = callPackage ../development/python-modules/pynitrokey { };
+
   backcall = callPackage ../development/python-modules/backcall { };
 
   backoff = callPackage ../development/python-modules/backoff { };
