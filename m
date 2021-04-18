From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] not for merge: test if ofborg tests passthru.tests
Date: Sun, 18 Apr 2021 10:09:30 +0000
Message-ID: <119784.patch.f6a33cfe9212@nixpkgs.nixlore.dev>
In-Reply-To: <119784@nixpkgs.nixlore.dev>
References: <119784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119784/commits/f6a33cfe92127b233170487faf3c17200ffde700
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please ignore :)
---
 .../networking/seaweedfs/default.nix          | 47 ++++++++++++-------
 1 file changed, 29 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/networking/seaweedfs/default.nix b/pkgs/applications/networking/seaweedfs/default.nix
index 23d2d498d6c0..4b60d10711bc 100644
--- a/pkgs/applications/networking/seaweedfs/default.nix
+++ b/pkgs/applications/networking/seaweedfs/default.nix
@@ -1,24 +1,35 @@
-{ lib, fetchFromGitHub, buildGoModule }:
+{ lib
+, fetchFromGitHub
+, buildGoModule
+, runCommand
+}:
 
-buildGoModule rec {
-  pname = "seaweedfs";
-  version = "2.36";
+let
+  seaweedfs = buildGoModule rec {
+    pname = "seaweedfs";
+    version = "2.36";
 
-  src = fetchFromGitHub {
-    owner = "chrislusf";
-    repo = "seaweedfs";
-    rev = version;
-    sha256 = "sha256-BVn+mV5SjyODcT+O8LXfGA42/Si5+GrdkjP0tAPiuTM=";
-  };
+    src = fetchFromGitHub {
+      owner = "chrislusf";
+      repo = "seaweedfs";
+      rev = version;
+      sha256 = "sha256-BVn+mV5SjyODcT+O8LXfGA42/Si5+GrdkjP0tAPiuTM=";
+    };
+
+    vendorSha256 = "sha256-qdgnoh+53o3idCfpkEFGK88aUVb2F6oHlSRZncs2hyY=";
 
-  vendorSha256 = "sha256-qdgnoh+53o3idCfpkEFGK88aUVb2F6oHlSRZncs2hyY=";
+    subPackages = [ "weed" ];
 
-  subPackages = [ "weed" ];
+    passthru.tests.check-version = runCommand "weed-version" {} ''
+      ${seaweedfs}/bin/weed version | grep -Fw ${version}x
+      mkdir $out
+    '';
 
-  meta = with lib; {
-    description = "Simple and highly scalable distributed file system";
-    homepage = "https://github.com/chrislusf/seaweedfs";
-    maintainers = [ maintainers.raboof ];
-    license = licenses.asl20;
+    meta = with lib; {
+      description = "Simple and highly scalable distributed file system";
+      homepage = "https://github.com/chrislusf/seaweedfs";
+      maintainers = [ maintainers.raboof ];
+      license = licenses.asl20;
+    };
   };
-}
+in seaweedfs
