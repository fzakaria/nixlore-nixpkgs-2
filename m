From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap.gnumake: init at 4.4.1
Date: Wed, 10 May 2023 20:00:22 +0000
Message-ID: <231019.rc1190341510@nixpkgs.nixlore.dev>
In-Reply-To: <231019.rc1189851431@nixpkgs.nixlore.dev>
References: <231019@nixpkgs.nixlore.dev> <231019.rc1189851431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231019#discussion_r1190341510
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  SRCS = lib.splitString " " (
> +    "addext.c argmatch.c backupfile.c "
> +    + "basename.c dirname.c "
> +    + "getopt.c getopt1.c inp.c "
> +    + "maketime.c partime.c "
> +    + "patch.c pch.c "
> +    + "quote.c quotearg.c quotesys.c "
> +    + "util.c version.c xmalloc.c");

```diff
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix
index 7bb02febc43d..2cfa47f729ed 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix
@@ -107,12 +107,36 @@ let
   ];

   # Maintenance note: list of source files derived from Basic.mk
-  make_SOURCES = lib.splitString " " (
-    "src/ar.c src/arscan.c src/commands.c src/default.c src/dir.c src/expand.c "
-    + "src/file.c src/function.c src/getopt.c src/getopt1.c src/guile.c src/hash.c "
-    + "src/implicit.c src/job.c src/load.c src/loadapi.c src/main.c src/misc.c "
-    + "src/output.c src/read.c src/remake.c src/rule.c src/shuffle.c src/signame.c "
-    + "src/strcache.c src/variable.c src/version.c src/vpath.c");
+  make_SOURCES = map (f: "src/" + f) [
+    "ar.c"
+    "arscan.c"
+    "commands.c"
+    "default.c"
+    "dir.c"
+    "expand.c"
+    "file.c"
+    "function.c"
+    "getopt.c"
+    "getopt1.c"
+    "guile.c"
+    "hash.c"
+    "implicit.c"
+    "job.c"
+    "load.c"
+    "loadapi.c"
+    "main.c"
+    "misc.c"
+    "output.c"
+    "read.c"
+    "remake.c"
+    "rule.c"
+    "shuffle.c"
+    "signame.c"
+    "strcache.c"
+    "variable.c"
+    "version.c"
+    "vpath.c"
+  ];
   glob_SOURCES = [ "lib/fnmatch.c" "lib/glob.c" ];
   remote_SOURCES = [ "src/remote-stub.c" ];
   sources = make_SOURCES ++ glob_SOURCES ++ remote_SOURCES ++ [
```
