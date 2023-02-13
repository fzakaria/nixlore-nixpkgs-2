From: "Sheldon Neuberger" <sneuberger@snapchat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] f
Date: Mon, 13 Feb 2023 19:19:09 +0000
Message-ID: <216204.patch.5393df56fbf8@nixpkgs.nixlore.dev>
In-Reply-To: <216204@nixpkgs.nixlore.dev>
References: <216204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216204/commits/5393df56fbf8cc350c59cd256f17dd3bc69351e0
X-GitHub-Login: sheldonneuberger-sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/ndk-bundle/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
index cc99dfb2971c..4578ea49ce73 100644
--- a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
+++ b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
@@ -37,11 +37,9 @@ deployAndroidPackage {
         addAutoPatchelfSearchPath $out/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/lib64
     fi
 
-    if [ -d toolchains/llvm/prebuilt/linux-x86_64 ]; then
-        find toolchains/llvm/prebuilt/linux-x86_64 -type d -name bin -or -name lib64 | while read dir; do
-            autoPatchelf "$dir"
-        done
-    fi
+    find toolchains -type d -name bin -or -name lib64 | while read dir; do
+        autoPatchelf "$dir"
+    done
 
     # fix ineffective PROGDIR / MYNDKDIR determination
     for progname in ndk-build; do
