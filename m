From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ceph: Remove obsolete scipy override.
Date: Thu, 09 Dec 2021 06:51:09 +0000
Message-ID: <149793.patch.4699438d876a@nixpkgs.nixlore.dev>
In-Reply-To: <149793@nixpkgs.nixlore.dev>
References: <149793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149793/commits/4699438d876a9db7497c73fbcc04de002f0f9b9c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mentioned bugs have merged linked pull requests a long time ago:

* https://github.com/ceph/ceph/commit/b9dea87ff1d39d0b9ba2ab469852b78aaa49529b
  in Ceph v15.1.0
* https://github.com/ceph/ceph/commit/f701ed8b261b5414a4b3c8e12b11f9fbdafecd7a
  in Ceph v16.1.0

(cherry picked from commit c6cb7badab8353e84a716710cdc777fb069209fe)
---
 pkgs/tools/filesystems/ceph/default.nix | 16 +---------------
 1 file changed, 1 insertion(+), 15 deletions(-)

diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index 913367084ed2..2c5b731285e4 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -104,21 +104,7 @@ let
     meta = getMeta "Ceph common module for code shared by manager modules";
   };
 
-  python = python3.override {
-    packageOverrides = self: super: {
-      # scipy > 1.3 breaks diskprediction_local, leading to mgr hang on startup
-      # Bump once these issues are resolved:
-      # https://tracker.ceph.com/issues/42764 https://tracker.ceph.com/issues/45147
-      scipy = super.scipy.overridePythonAttrs (oldAttrs: rec {
-        version = "1.3.3";
-        src = oldAttrs.src.override {
-          inherit version;
-          sha256 = "02iqb7ws7fw5fd1a83hx705pzrw1imj7z0bphjsl4bfvw254xgv4";
-        };
-        doCheck = false;
-      });
-    };
-  };
+  python = python3;
 
   ceph-python-env = python.withPackages (ps: [
     ps.sphinx
