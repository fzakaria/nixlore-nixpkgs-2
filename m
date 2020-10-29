From: "Sebastien Braun" <sebastien@sebbraun.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogs: 0.11.91 -> 0.12.3
Date: Thu, 29 Oct 2020 14:35:27 +0000
Message-ID: <102053.patch.321fe3d77ffd@nixpkgs.nixlore.dev>
In-Reply-To: <102053@nixpkgs.nixlore.dev>
References: <102053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102053/commits/321fe3d77ffd44220f9c116a20cb955edfb51848
X-GitHub-Login: braunse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gogs/default.nix  |  2 +-
 .../version-management/gogs/static-root-path.patch     | 10 +++++-----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/version-management/gogs/default.nix b/pkgs/applications/version-management/gogs/default.nix
index 48667ad8be39..66f5c44083da 100644
--- a/pkgs/applications/version-management/gogs/default.nix
+++ b/pkgs/applications/version-management/gogs/default.nix
@@ -8,7 +8,7 @@ with stdenv.lib;
 
 buildGoPackage rec {
   pname = "gogs";
-  version = "0.11.91";
+  version = "0.12.3";
 
   src = fetchFromGitHub {
     owner = "gogs";
diff --git a/pkgs/applications/version-management/gogs/static-root-path.patch b/pkgs/applications/version-management/gogs/static-root-path.patch
index 9eaa72a0c85d..713f6fb9c875 100644
--- a/pkgs/applications/version-management/gogs/static-root-path.patch
+++ b/pkgs/applications/version-management/gogs/static-root-path.patch
@@ -1,8 +1,8 @@
-diff --git a/pkg/setting/setting.go b/pkg/setting/setting.go
-index f206592d..796da6ef 100644
---- a/pkg/setting/setting.go
-+++ b/pkg/setting/setting.go
-@@ -474,7 +474,7 @@ func NewContext() {
+Index: source/pkg/setting/setting.go
+===================================================================
+--- source.orig/pkg/setting/setting.go
++++ source/pkg/setting/setting.go
+@@ -489,7 +489,7 @@ func NewContext() {
  	LocalURL = sec.Key("LOCAL_ROOT_URL").MustString(string(Protocol) + "://localhost:" + HTTPPort + "/")
  	OfflineMode = sec.Key("OFFLINE_MODE").MustBool()
  	DisableRouterLog = sec.Key("DISABLE_ROUTER_LOG").MustBool()
