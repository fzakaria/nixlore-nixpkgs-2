From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Fri, 11 Dec 2020 04:34:37 +0000
Message-ID: <89775.rc540684081@nixpkgs.nixlore.dev>
In-Reply-To: <89775.rc537323682@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.rc537323682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r540684081
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
> @@ -0,0 +1,107 @@
> [...]
> +      tools = "26.1.1";
> +      platformTools = "30.0.5";
> +      buildTools = "30.0.2";
> +      ndk = "21.3.6528147";
> +      cmake = "3.10.2";
> +    };
> +
> +    platforms = ["23" "24" "25" "26" "27" "28" "29"];

It looks like it may be because home-assistant doesn't pin the build-tools version in its build.gradle to be identical to the build-tools we declare in the androidenv. Using the brand new 30.0.3 and this patch, it gets up until `:app:validateSigningFullRelease FAILED` because I don't have a keystore set up.

```patch
diff --git a/app/build.gradle.kts b/app/build.gradle.kts
index 26e4218..f076d9a 100644
--- a/app/build.gradle.kts
+++ b/app/build.gradle.kts
@@ -13,6 +13,7 @@ plugins {

 android {
     compileSdkVersion(Config.Android.compileSdk)
+    buildToolsVersion(Config.Android.buildTools)

     ndkVersion = Config.Android.ndk

diff --git a/buildSrc/src/main/kotlin/Config.kt b/buildSrc/src/main/kotlin/Config.kt
index 7213504..72c046a 100644
--- a/buildSrc/src/main/kotlin/Config.kt
+++ b/buildSrc/src/main/kotlin/Config.kt
@@ -13,6 +13,7 @@ object Config {
         const val minSdk = 21
         const val targetSdk = 30
         const val ndk = "21.3.6528147"
+        const val buildTools = "30.0.3"
     }

     object Dependency {
diff --git a/common/build.gradle.kts b/common/build.gradle.kts
index 9b0e63c..116e299 100644
--- a/common/build.gradle.kts
+++ b/common/build.gradle.kts
@@ -9,6 +9,7 @@ val homeAssistantAndroidRateLimitUrl: String by project

 android {
     compileSdkVersion(Config.Android.compileSdk)
+    buildToolsVersion(Config.Android.buildTools)

     defaultConfig {
         minSdkVersion(Config.Android.minSdk)
```
