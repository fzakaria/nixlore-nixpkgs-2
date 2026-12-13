From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c3c: provide the macOS SDK to the tests in the darwin sandbox
Date: Sun, 13 Dec 2026 20:47:14 +0000
Message-ID: <602020.patch.643096d2711f@nixpkgs.nixlore.dev>
In-Reply-To: <602020@nixpkgs.nixlore.dev>
References: <602020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602020/commits/643096d2711f7e82e96d2d037e5a13e31c8c50fb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c3/c3c/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/c3/c3c/package.nix b/pkgs/by-name/c3/c3c/package.nix
index a76070b6468b..d88a9c4cf80e 100644
--- a/pkgs/by-name/c3/c3c/package.nix
+++ b/pkgs/by-name/c3/c3c/package.nix
@@ -8,6 +8,8 @@
   libxml2,
   libffi,
   xar,
+  apple-sdk,
+  linkFarm,
   versionCheckHook,
   rev ? "unknown",
   debug ? false,
@@ -56,6 +58,12 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [ python3 ];
 
+  # c3c looks for a macOS SDK in Xcode or the Command Line Tools, which the
+  # build sandbox hides, and then in $XDG_CACHE_HOME/c3/MacOSX.sdk
+  env = lib.optionalAttrs llvmPackages.stdenv.hostPlatform.isDarwin {
+    XDG_CACHE_HOME = linkFarm "c3c-sdk-cache" { "c3/MacOSX.sdk" = apple-sdk.sdkroot; };
+  };
+
   doCheck =
     lib.elem llvmPackages.stdenv.system [
       "x86_64-linux"
