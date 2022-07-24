From: "Van Tuan Vo" <mail@tuan-vo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] androidenv: fix ndk linking for ndk < 23
Date: Sun, 24 Jul 2022 13:24:05 +0000
Message-ID: <182697.patch.e8dfc2d72a70@nixpkgs.nixlore.dev>
In-Reply-To: <182697@nixpkgs.nixlore.dev>
References: <182697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182697/commits/e8dfc2d72a7071183dfef4bf720dd65021a61f32
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/ndk-bundle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
index 5d0e2c2b171f..0f3e7e4faa23 100644
--- a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
+++ b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
@@ -23,7 +23,7 @@ deployAndroidPackage {
     # to still support the old standalone toolchains builds.
     if [ -d $out/libexec/android-sdk/ndk ] && [ ! -d $out/libexec/android-sdk/ndk-bundle ]; then
         ln -sf $out/libexec/android-sdk/ndk/${package.revision} $out/libexec/android-sdk/ndk-bundle
-    else
+    elif [ ! -d $out/libexec/android-sdk/ndk-bundle ]; then
         echo "The ndk-bundle layout has changed. The nix expressions have to be updated!"
         exit 1
     fi
