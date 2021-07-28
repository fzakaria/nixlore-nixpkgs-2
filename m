From: "Phillip Cloud" <cpcloud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] google-compute-engine: use boto3 with python >= 3.9
Date: Wed, 28 Jul 2021 01:14:06 +0000
Message-ID: <131756.patch.bb7bb6a826d1@nixpkgs.nixlore.dev>
In-Reply-To: <131756@nixpkgs.nixlore.dev>
References: <131756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131756/commits/bb7bb6a826d19501c669e6b0dd7d598902727868
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/google-compute-engine/default.nix     | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/virtualization/google-compute-engine/default.nix b/pkgs/tools/virtualization/google-compute-engine/default.nix
index ad187544aea2..83251f771447 100644
--- a/pkgs/tools/virtualization/google-compute-engine/default.nix
+++ b/pkgs/tools/virtualization/google-compute-engine/default.nix
@@ -6,8 +6,10 @@
 , systemd
 , util-linux
 , boto
+, boto3
 , setuptools
 , distro
+, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -22,7 +24,12 @@ buildPythonPackage rec {
   };
 
   buildInputs = [ bash ];
-  propagatedBuildInputs = [ boto setuptools distro ];
+  propagatedBuildInputs = [
+    setuptools
+    distro
+    # boto isn't compatible with python3.9, but boto3 is
+    (if pythonOlder "3.9" then boto else boto3)
+  ];
 
   postPatch = ''
     for file in $(find google_compute_engine -type f); do
