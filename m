From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Wed, 17 Aug 2022 11:37:56 +0000
Message-ID: <177578.c1217894574@nixpkgs.nixlore.dev>
In-Reply-To: <177578@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#issuecomment-1217894574
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a bit of digging and found that the issue stems from fact that the glue_version is [derived from the modified time of the .cs files on the local file system](https://github.com/godotengine/godot/blob/991bb6ac74ac8c09d7683041b50a8ced3a2defb1/modules/mono/build_scripts/gen_cs_glue_version.py#L4-L13). As this mtime is unique to the local filesystem, it won't result in the same glue_version even if we are compiling the exact same source code.

To prove this, we can get the glue_version of the official build:
```console
$ godot-mono-fhs --generate-mono-glue ./glue
...
$ grep -r glue_version glue/
glue/GodotSharp/GodotSharp/Generated/NativeCalls.cs:        internal static uint cs_glue_version = 1659663616;
...
 ```
Then, after hard-coding it with this simple patch, exports work perfectly:
```diff
diff --git a/modules/mono/build_scripts/gen_cs_glue_version.py b/modules/mono/build_scripts/gen_cs_glue_version.py
index 98bbb4d9be..17287aa0a0 100644
--- a/modules/mono/build_scripts/gen_cs_glue_version.py
+++ b/modules/mono/build_scripts/gen_cs_glue_version.py
@@ -10,7 +10,7 @@ def generate_header(solution_dir, version_header_dst):
             mtime = os.path.getmtime(filepath)
             latest_mtime = mtime if mtime > latest_mtime else latest_mtime
 
-    glue_version = int(latest_mtime)  # The latest modified time will do for now
+    glue_version = 1659663616 # Version from glue generated using official build
 
     with open(version_header_dst, "w") as version_header:
         version_header.write("/* THIS FILE IS GENERATED DO NOT EDIT */\n")
```
```diff
diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
index 74f94ede1a6..5f5345bb60c 100644
--- a/pkgs/development/tools/godot/default.nix
+++ b/pkgs/development/tools/godot/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (self: {
     zlib
   ];
 
-  patches = [ ./detect.py.patch ];
+  patches = [ ./detect.py.patch ./gen_cs_glue_version.py.patch ];
 
   enableParallelBuilding = true;
```

> I'm not really sure how the export templates are used exactly, but I would guess you should use the ones built by the godot-mono-export-templates derivation, rather than ones downloaded from somewhere. Have you tried those, and do they work any better?

Using custom export templates might be necessary if the engine has been modified or we are targeting an unsupported platform/architecture, but a vanilla build *should* be compatible with official export templates of the same version.

I have tried exporting using the godot-mono-export-templates derivation. It results in a working export that I can run on my local macine (even without having to use `steam-run`), but there are a couple of problems:
- The derivation only contains a single export template for Linux 64bit release. This means that it cannot be used to export for other platforms, whereas the official export templates contain debug and release templates for all officially supported platforms:
  ```console
  $ ls /nix/store/q1q065fagfcjcq622dbqff7g9l7h947p-godot-mono-export-templates-3.5/share/godot/templates/3.5.stable/
  data.mono.x11.64.release  libmonosgen-2.0.so  linux_x11_64_release
  $ ls ~/.local/share/godot/templates/3.5.stable.mono/ # Official export templates
  android_debug.apk                   data.mono.x11.32.release_debug  osx.zip
  android_release.apk                 data.mono.x11.64.release        version.txt
  android_source.zip                  data.mono.x11.64.release_debug  webassembly_debug.zip
  bcl                                 iphone-mono-libs                webassembly_release.zip
  data.mono.windows.32.release        iphone.zip                      windows_32_debug.exe
  data.mono.windows.32.release_debug  linux_x11_32_debug              windows_32_release.exe
  data.mono.windows.64.release        linux_x11_32_release            windows_64_debug.exe
  data.mono.windows.64.release_debug  linux_x11_64_debug              windows_64_release.exe
  data.mono.x11.32.release            linux_x11_64_release
  ```
- The binary exported using that template contains hard-coded paths to the nix store meaning it doesn't work on other Linux systems and may not even work on other NixOS systems depending on their config/nixpkgs version.

However, I do think the export-template derivations could still be useful for creating nix packages of Godot projects where an export is performed as part of the build process.

I'm not sure what we can do about this problem other than open an issue upstream suggesting the use of reproducible method of generating the glue_version (perhaps using file hashes?). Otherwise, as a workaround, we could always get the glue_version from the official mono builds (perhaps as part of make-deps?) and patch it in.
