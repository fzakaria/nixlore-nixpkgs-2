From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Apply suggestions from code review
Date: Fri, 09 Jul 2021 02:06:54 +0000
Message-ID: <129710.patch.acb5e3228620@nixpkgs.nixlore.dev>
In-Reply-To: <129710@nixpkgs.nixlore.dev>
References: <129710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129710/commits/acb5e32286206573a06b8ebfe4b37bd4eabff18e
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/psi-plus/default.nix     | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
index 6aaab9c092c2..51dd50ca147e 100644
--- a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
+++ b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
@@ -40,9 +40,6 @@ assert builtins.elem (lib.toLower chatType) [
   "webengine" # QtWebEngine (see https://wiki.qt.io/QtWebEngine)
 ];
 
-assert builtins.isBool voiceMessagesSupport;
-assert builtins.isBool enablePlugins;
-assert builtins.isBool enablePsiMedia;
 assert enablePsiMedia -> enablePlugins;
 
 mkDerivation rec {
@@ -60,9 +57,7 @@ mkDerivation rec {
     "-DCHAT_TYPE=${chatType}"
     "-DENABLE_PLUGINS=${if enablePlugins then "ON" else "OFF"}"
     "-DBUILD_PSIMEDIA=${if enablePsiMedia then "ON" else "OFF"}"
-  ] ++ (
-    assert builtins.all builtins.isString extraCmakeFlags; extraCmakeFlags
-  );
+  ];
 
   nativeBuildInputs = [
     cmake
