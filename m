From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hickle: mark as broken
Date: Thu, 13 May 2021 19:27:27 +0000
Message-ID: <122879.patch.277996b0e93d@nixpkgs.nixlore.dev>
In-Reply-To: <122879@nixpkgs.nixlore.dev>
References: <122879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122879/commits/277996b0e93d50812d7b61c12a566f385eebb17f
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like this will be broken until
https://github.com/telegraphic/hickle/issues/143 is addressed
---
 pkgs/development/python-modules/hickle/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/hickle/default.nix b/pkgs/development/python-modules/hickle/default.nix
index 036122f702b4..1d6d6b39d043 100644
--- a/pkgs/development/python-modules/hickle/default.nix
+++ b/pkgs/development/python-modules/hickle/default.nix
@@ -42,6 +42,8 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "hickle" ];
 
   meta = {
+    # incompatible with h5py>=3.0, see https://github.com/telegraphic/hickle/issues/143
+    broken = true;
     description = "Serialize Python data to HDF5";
     homepage = "https://github.com/telegraphic/hickle";
     license = lib.licenses.mit;
