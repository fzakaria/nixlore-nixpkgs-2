From: "Phillip Cloud" <cpcloud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] google-compute-engine: use boto3 unconditionally
Date: Wed, 28 Jul 2021 01:14:07 +0000
Message-ID: <131756.patch.bf79bba342e3@nixpkgs.nixlore.dev>
In-Reply-To: <131756@nixpkgs.nixlore.dev>
References: <131756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131756/commits/bf79bba342e381082b38e8e080e3cb1433e71346
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/google-compute-engine/default.nix      | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/tools/virtualization/google-compute-engine/default.nix b/pkgs/tools/virtualization/google-compute-engine/default.nix
index 83251f771447..c0bcf4f6de34 100644
--- a/pkgs/tools/virtualization/google-compute-engine/default.nix
+++ b/pkgs/tools/virtualization/google-compute-engine/default.nix
@@ -5,7 +5,6 @@
 , bashInteractive
 , systemd
 , util-linux
-, boto
 , boto3
 , setuptools
 , distro
@@ -24,12 +23,7 @@ buildPythonPackage rec {
   };
 
   buildInputs = [ bash ];
-  propagatedBuildInputs = [
-    setuptools
-    distro
-    # boto isn't compatible with python3.9, but boto3 is
-    (if pythonOlder "3.9" then boto else boto3)
-  ];
+  propagatedBuildInputs = [ boto3 setuptools distro ];
 
   postPatch = ''
     for file in $(find google_compute_engine -type f); do
