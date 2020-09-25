From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer 1.18.0: Build documentation?
Date: Fri, 25 Sep 2020 16:47:09 +0000
Message-ID: <98769.c699035317@nixpkgs.nixlore.dev>
In-Reply-To: <98769@nixpkgs.nixlore.dev>
References: <98769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98769#issuecomment-699035317
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That didn't work:

```
WARNING(B: [gi-extension]: (missing-gir-include): Couldn't find a gir for Gst-1.0.gir
An unknown error happened while building the documentation and hotdoc cannot recover from it. Please report a bug with this error message and the steps to reproduce it
Traceback (most recent call last):
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/run_hotdoc.py", line 294, in execute_command
    app.run()
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/run_hotdoc.py", line 107, in run
    self.project.setup()
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/core/project.py", line 183, in setup
    extension.setup()
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/extensions/gi/gi_extension.py", line 190, in setup
    self.__scan_sources()
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/extensions/gi/gi_extension.py", line 943, in __scan_sources
    self.__scan_node(root)
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/extensions/gi/gi_extension.py", line 938, in __scan_node
    self.__scan_node(cnode)
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/extensions/gi/gi_extension.py", line 938, in __scan_node
    self.__scan_node(cnode)
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/extensions/gi/gi_extension.py", line 913, in __scan_node
    self.__create_structure(GIClassSymbol, node, gi_name)
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/extensions/gi/gi_extension.py", line 780, in __create_structure
    res = self.__create_class_symbol(node, gi_name,
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/extensions/gi/gi_extension.py", line 818, in __create_class_symbol
    hierarchy = get_klass_parents(gi_name)
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/extensions/gi/node_cache.py", line 115, in get_klass_parents
    __get_parent_link_recurse(parents[0], res)
TypeError: 'dict_keyiterator' object is not subscriptable
FAILED: meson-install
/nix/store/1ivl94srr4rrpdsdzby4mrjwjpv1zx3g-meson-0.55.1/bin/meson install --no-rebuild
ninja: build stopped: subcommand failed.
builder for '/nix/store/8l5ms4xpf7dvqirvj3w1y04glqk2jg64-gstreamer-1.18.0.drv' failed with exit code 1
error: build of '/nix/store/8l5ms4xpf7dvqirvj3w1y04glqk2jg64-gstreamer-1.18.0.drv' failed
```

The error seems unrelated to the changes:

```patch
diff --git i/pkgs/development/libraries/gstreamer/core/default.nix w/pkgs/development/libraries/gstreamer/core/default.nix
index 94227821254..4935dbdcf91 100644
--- i/pkgs/development/libraries/gstreamer/core/default.nix
+++ w/pkgs/development/libraries/gstreamer/core/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   pname = "gstreamer";
   version = "1.18.0";
 
-  outputs = [ "out" "dev" "devdoc" ];
+  outputs = [ "out" "dev" "doc" ];
   outputBin = "dev";
 
   src = fetchurl {
@@ -34,6 +34,10 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./fix_pkgconfig_includedir.patch
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/doronbehar/gstreamer/-/commit/61d5c23e0d41884d032b774703c4fdb120acfa40.diff";
+      sha256 = "0m08ppdpkvkya5p65v0flbiqzgj0f76bamxnqdfw8vw6cjxsixj4";
+    })
   ];
 
   nativeBuildInputs = [
```
