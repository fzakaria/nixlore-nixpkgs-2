From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bitcash: init at 0.6.0
Date: Tue, 24 Nov 2020 07:55:23 +0000
Message-ID: <104748.patch.e602577b8ec4@nixpkgs.nixlore.dev>
In-Reply-To: <104748@nixpkgs.nixlore.dev>
References: <104748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104748/commits/e602577b8ec421e2cb7d6addb994ef3f5c18a8d7
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bitcash/default.nix        | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/bitcash/default.nix

diff --git a/pkgs/development/python-modules/bitcash/default.nix b/pkgs/development/python-modules/bitcash/default.nix
new file mode 100644
index 000000000000..201fe4d631fd
--- /dev/null
+++ b/pkgs/development/python-modules/bitcash/default.nix
@@ -0,0 +1,23 @@
+{ lib, stdenv, buildPythonPackage, fetchPypi, coincurve, requests, cashaddress-regtest, click }:
+
+buildPythonPackage rec {
+  pname = "bitcash";
+  version = "0.6.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "09i6fvjc2mrz4s956pcjrrb5xab8wf542pirybzf6wbh4n57kisq";
+  };
+
+  propagatedBuildInputs = [ coincurve requests cashaddress-regtest ];
+
+  checkInputs = [ click ];
+
+  meta = with lib; {
+    description = "Python 3 Bitcoin Cash Library";
+    homepage = "https://github.com/pybitcash/bitcash";
+    license = licenses.mit;
+    maintainers = with maintainers; [ siraben ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ff72b66c1d7e..4457bf6b0ef3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -872,6 +872,8 @@ in {
 
   bitbucket-cli = callPackage ../development/python-modules/bitbucket-cli { };
 
+  bitcash = callPackage ../development/python-modules/bitcash { };
+
   bitcoinlib = callPackage ../development/python-modules/bitcoinlib { };
 
   bitcoin-price-api = callPackage ../development/python-modules/bitcoin-price-api { };
