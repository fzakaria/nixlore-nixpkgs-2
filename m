From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Decouple from JDK 8 and support Java Toolchains
Date: Wed, 17 Nov 2021 07:34:19 +0000
Message-ID: <119444.rc750961070@nixpkgs.nixlore.dev>
In-Reply-To: <119444.rc750847090@nixpkgs.nixlore.dev>
References: <119444@nixpkgs.nixlore.dev> <119444.rc750847090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119444#discussion_r750961070
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/gen.nix b/pkgs/development/tools/build-managers/gradle/gen.nix
> @@ -0,0 +1,66 @@
> [...]
> +      --set JAVA_HOME ${java} \
> +      --add-flags "-classpath $gradle_launcher_jar org.gradle.launcher.GradleMain"
> +  '';
> +
> +  fixupPhase = if (!stdenv.isLinux) then
> +    ":"
> +  else
> +    let arch = if stdenv.is64bit then "amd64" else "i386";

Do you mean something like the following?

```diff
diff --git a/pkgs/development/tools/build-managers/gradle/gen.nix b/pkgs/development/tools/build-managers/gradle/gen.nix
index cdea1ba56cb..a10c3ab405a 100644
--- a/pkgs/development/tools/build-managers/gradle/gen.nix
+++ b/pkgs/development/tools/build-managers/gradle/gen.nix
@@ -27,24 +27,22 @@ stdenv.mkDerivation rec {
       --add-flags "-classpath $gradle_launcher_jar org.gradle.launcher.GradleMain"
   '';

-  fixupPhase = if (!stdenv.isLinux) then
-    ":"
-  else
-    let arch = if stdenv.is64bit then "amd64" else "i386";
-    in ''
-      ...
+  dontFixup = (!stdenv.isLinux);
+  fixupPhase = let arch = if stdenv.is64bit then "amd64" else "i386";
+  in ''
+    ...

```
