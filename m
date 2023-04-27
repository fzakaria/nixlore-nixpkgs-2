From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourse package update script can't find gem
Date: Thu, 27 Apr 2023 05:49:01 +0000
Message-ID: <228426.c1524755784@nixpkgs.nixlore.dev>
In-Reply-To: <228426@nixpkgs.nixlore.dev>
References: <228426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228426#issuecomment-1524755784
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/discourse/discourse/commit/6e522e4aad6814fae79bcb46ffe73449394101f8 added `sass-embedded` as dependency, which in turn depends on `dart-sass-embedded`.

`dart-sass-embedded` isn't in nixpkgs yet, but there is a PR for it:
- https://github.com/NixOS/nixpkgs/pull/227286

https://github.com/ntkme/sass-embedded-host-ruby/blob/f6ca1c9fe5b635979fff3888e3ec2d19ca9a06fc/ext/sass/Rakefile#L20-L24 is a bit unfortunate.
`SASS_EMBEDDED` can be used to specify a path of `dart-sass-embedded` instead of downloading it from GitHub releases, but it has to be a `tar.gz` to unpack.

Might be worth patching, not sure.
For now, I fixed just `git apply` #227286 and used `dart-sass-embedded.src`. This will break as soon as `dart-sass-embedded` is built from source (instead of relying on release blobs):

```patch
diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 504a96d3614..d851054698f 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -38,6 +38,7 @@
 , fixup_yarn_lock
 , nodePackages
 , nodejs_16
+, dart-sass-embedded
 
 , plugins ? []
 }@args:
@@ -186,6 +187,11 @@ let
               cp $(readlink -f ${libpsl}/lib/libpsl.so) vendor/libpsl.x86_64.so
             '';
           };
+          sass-embedded = gems.sass-embedded // {
+            postPatch = ''
+              export SASS_EMBEDDED=${dart-sass-embedded.src}
+            '';
+          };
         };
 
     groups = [
```


But there are two more issues:

https://github.com/discourse/discourse/commit/c320c286f92cc610a27f853a37cdc276227c44b1 added a `postinstall` hook to `app/assets/javascripts/discourse/package.json` which tries to call `../node_modules/.bin/patch-package`, but errors out because at this point in time this hasn't been `patchShebangs`-ed yet.

Fixed with:

```patch
diff --git a/pkgs/servers/web-apps/discourse/asserts_patch-package_from_path.patch b/pkgs/servers/web-apps/discourse/asserts_patch-package_from_path.patch
new file mode 100644
index 00000000000..9f7d98b069f
--- /dev/null
+++ b/pkgs/servers/web-apps/discourse/asserts_patch-package_from_path.patch
@@ -0,0 +1,13 @@
+diff --git a/app/assets/javascripts/discourse/package.json b/app/assets/javascripts/discourse/package.json
+index 9e4533d2..e57f8a5f 100644
+--- a/app/assets/javascripts/discourse/package.json
++++ b/app/assets/javascripts/discourse/package.json
+@@ -14,7 +14,7 @@
+     "build": "ember build",
+     "start": "ember serve",
+     "test": "ember test",
+-    "postinstall": "yarn --silent --cwd .. patch-package"
++    "postinstall": "patch-package"
+   },
+   "dependencies": {
+     "@babel/core": "^7.21.4",
diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 504a96d3614..0a394e66ecb 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -199,7 +199,7 @@ let
 
     yarnOfflineCache = fetchYarnDeps {
       yarnLock = src + "/app/assets/javascripts/yarn.lock";
-      sha256 = "0ryc4p5s35mzg1p71z98x5fvr5fpldmgghdi1viha4ckbpv153lw";
+      sha256 = "0a20kns4irdpzzx2dvdjbi0m3s754gp737q08z5nlcnffxqvykrk";
     };
 
     nativeBuildInputs = runtimeDeps ++ [
@@ -207,6 +207,7 @@ let
       redis
       nodePackages.uglify-js
       nodePackages.terser
+      nodePackages.patch-package
       yarn
       nodejs_16
     ];
@@ -226,6 +227,12 @@ let
       # Fix the rake command used to recursively execute itself in the
       # assets precompilation task.
       ./assets_rake_command.patch
+
+      # `app/assets/javascripts/discourse/package.json`'s postinstall
+      # hook tries to call `../node_modules/.bin/patch-package`, which
+      # hasn't been `patchShebangs`-ed yet. So instead we just use
+      # `patch-package` from `nativeBuildInputs`.
+      ./asserts_patch-package_from_path.patch
     ];
 
     # We have to set up an environment that is close enough to
``` 

And finally, discourse bumped its minimal ruby version to 3.2:
```patch
diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 504a96d3614..fd0e3fc5a2a 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -8,7 +8,7 @@
 , bundlerEnv
 , callPackage
 
-, ruby_3_1
+, ruby_3_2
 , replace
 , gzip
 , gnutar
@@ -52,7 +52,7 @@ let
     sha256 = "sha256-wkNTm5/QyujPcMUrnc6eWmjhrRQAthhmejmjpy6zmbE=";
   };
 
-  ruby = ruby_3_1;
+  ruby = ruby_3_2;
 
   runtimeDeps = [
     # For backups, themes and assets
```
