From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: use https to download src, use inherit
Date: Fri, 19 May 2023 21:03:36 +0000
Message-ID: <232896.patch.264f60811ed5@nixpkgs.nixlore.dev>
In-Reply-To: <232896@nixpkgs.nixlore.dev>
References: <232896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232896/commits/264f60811ed58c6e184389dba410dc48e30f6c3c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/ceph/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index 34befedf18b7..43f11b37cbef 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -225,11 +225,11 @@ let
     cmd2
     colorama
   ]);
-  sitePackages = ceph-python-env.python.sitePackages;
+  inherit (ceph-python-env.python) sitePackages;
 
   version = "17.2.5";
   src = fetchurl {
-    url = "http://download.ceph.com/tarballs/ceph-${version}.tar.gz";
+    url = "https://download.ceph.com/tarballs/ceph-${version}.tar.gz";
     hash = "sha256-NiJpwUeROvh0siSaRoRrDm+C0s61CvRiIrbd7JmRspo=";
   };
 in rec {
