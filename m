From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/42] gitea: fix build, move patch to substitution
Date: Mon, 03 Jan 2022 20:17:10 +0000
Message-ID: <153386.patch.556a181e93e6@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386/commits/556a181e93e66608012822175c585d300c8c72d4
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gitea/default.nix            |  9 +++------
 .../version-management/gitea/static-root-path.patch | 13 -------------
 2 files changed, 3 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/applications/version-management/gitea/static-root-path.patch

diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
index ba5b5e06f762..0315117f67fe 100644
--- a/pkgs/applications/version-management/gitea/default.nix
+++ b/pkgs/applications/version-management/gitea/default.nix
@@ -29,15 +29,12 @@ buildGoPackage rec {
     tar xvf $src -C ${src.name}/
   '';
 
-  sourceRoot = "source";
-
-  patches = [
-    ./static-root-path.patch
-  ];
+  sourceRoot = "${src.name}";
 
   postPatch = ''
     patchShebangs .
-    substituteInPlace modules/setting/setting.go --subst-var data
+    substituteInPlace modules/setting/setting.go \
+      --replace "StaticRootPath = AppWorkPath" "StaticRootPath = \"${placeholder "data"}\""
   '';
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/applications/version-management/gitea/static-root-path.patch b/pkgs/applications/version-management/gitea/static-root-path.patch
deleted file mode 100644
index e486397d9cf1..000000000000
--- a/pkgs/applications/version-management/gitea/static-root-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/modules/setting/setting.go b/modules/setting/setting.go
-index 45e55a2..9d18ee4 100644
---- a/modules/setting/setting.go
-+++ b/modules/setting/setting.go
-@@ -667,7 +667,7 @@ func NewContext() {
- 	OfflineMode = sec.Key("OFFLINE_MODE").MustBool()
- 	DisableRouterLog = sec.Key("DISABLE_ROUTER_LOG").MustBool()
- 	if len(StaticRootPath) == 0 {
--		StaticRootPath = AppWorkPath
-+		StaticRootPath = "@data@"
- 	}
- 	StaticRootPath = sec.Key("STATIC_ROOT_PATH").MustString(StaticRootPath)
- 	StaticCacheTime = sec.Key("STATIC_CACHE_TIME").MustDuration(6 * time.Hour)
