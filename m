From: "Brandon Black" <freedom@reardencode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] bitbox02: new python package
Date: Thu, 28 May 2020 18:04:50 +0000
Message-ID: <89119.patch.d704e893c79d@nixpkgs.nixlore.dev>
In-Reply-To: <89119@nixpkgs.nixlore.dev>
References: <89119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89119/commits/d704e893c79d677ab7fdf5af3cd08ecb5352abbb
X-GitHub-Login: reardencode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bitbox02/default.nix       | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/bitbox02/default.nix

diff --git a/pkgs/development/python-modules/bitbox02/default.nix b/pkgs/development/python-modules/bitbox02/default.nix
new file mode 100644
index 000000000000..e221c69e588f
--- /dev/null
+++ b/pkgs/development/python-modules/bitbox02/default.nix
@@ -0,0 +1,35 @@
+{ stdenv
+, buildPythonPackage
+, hidapi
+, noiseprotocol
+, protobuf
+, ecdsa
+, semver
+, typing-extensions
+, base58
+, pyserial
+, fetchPypi
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "bitbox02";
+  version = "2.0.3";
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1mcbg7bvlsii1kj2mm5686z01pwcc36qbqlhz4a8syjrzjm6pl2k";
+  };
+
+  doCheck = false; # No tests present, which causes check phase to fail
+
+  propagatedBuildInputs = [ hidapi noiseprotocol protobuf ecdsa semver typing-extensions base58 pyserial ];
+
+  meta = with stdenv.lib; {
+    description = "Communicate with your BitBox02 using Python";
+    homepage = "https://github.com/digitalbitbox/bitbox02-firmware";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ reardencode ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 043e60bc2cb5..400dba0d5bff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -518,6 +518,8 @@ in {
 
   bitarray = callPackage ../development/python-modules/bitarray { };
 
+  bitbox02 = callPackage ../development/python-modules/bitbox02 { };
+
   bitcoinlib = callPackage ../development/python-modules/bitcoinlib { };
 
   bitcoin-price-api = callPackage ../development/python-modules/bitcoin-price-api { };
