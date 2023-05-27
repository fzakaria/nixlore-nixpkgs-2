From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimal-bootstrap.live-bootstrap: add helper for fetching useful files
Date: Sat, 27 May 2023 17:33:12 +0000
Message-ID: <234468.patch.e2bb0bdd54a7@nixpkgs.nixlore.dev>
In-Reply-To: <234468@nixpkgs.nixlore.dev>
References: <234468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234468/commits/e2bb0bdd54a7f0ba7ca13d31e60ede0a5fa6bc3a
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The live-bootstrap project has a handful of files that make building this
software easier during the bootstrapping process. Generally these will be
Makefiles or patches.

This change adds a script to populate hashes in sources.nix and some
helper nix to make it easy to reference the files we want to fetch.
---
 .../linux/minimal-bootstrap/bash/2.nix        |  47 ++---
 .../linux/minimal-bootstrap/bzip2/default.nix |  14 +-
 .../minimal-bootstrap/coreutils/default.nix   |  52 ++----
 .../linux/minimal-bootstrap/default.nix       |   1 +
 .../minimal-bootstrap/gnugrep/default.nix     |  13 +-
 .../minimal-bootstrap/gnused/default.nix      |  11 +-
 .../live-bootstrap/default.nix                |  38 ++++
 .../live-bootstrap/fetch-sources.py           | 166 ++++++++++++++++++
 .../live-bootstrap/sources.nix                |  44 +++++
 9 files changed, 304 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/live-bootstrap/default.nix
 create mode 100755 pkgs/os-specific/linux/minimal-bootstrap/live-bootstrap/fetch-sources.py
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/live-bootstrap/sources.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
index 41e3547a7861..1e3148150f98 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
@@ -8,6 +8,7 @@
 , coreutils
 , mescc-tools-extra
 , bash_2_05
+, live-bootstrap
 }:
 let
   pname = "bash";
@@ -20,50 +21,28 @@ let
 
   # Thanks to the live-bootstrap project!
   # See https://github.com/fosslinux/live-bootstrap/blob/1bc4296091c51f53a5598050c8956d16e945b0f5/sysa/bash-2.05b/bash-2.05b.kaem
-  liveBootstrap = "https://github.com/fosslinux/live-bootstrap/raw/1bc4296091c51f53a5598050c8956d16e945b0f5/sysa/bash-2.05b";
-
-  main_mk = fetchurl {
-    url = "${liveBootstrap}/mk/main.mk";
-    sha256 = "0hj29q3pq3370p18sxkpvv9flb7yvx2fs96xxlxqlwa8lkimd0j4";
-  };
-
-  common_mk = fetchurl {
-    url = "${liveBootstrap}/mk/common.mk";
-    sha256 = "09rigxxf85p2ybnq248sai1gdx95yykc8jmwi4yjx389zh09mcr8";
+  lbf = live-bootstrap.packageFiles {
+    commit = "1bc4296091c51f53a5598050c8956d16e945b0f5";
+    parent = "sysa";
+    inherit pname version;
   };
 
-  builtins_mk = fetchurl {
-    url = "${liveBootstrap}/mk/builtins.mk";
-    sha256 = "0939dy5by1xhfmsjj6w63nlgk509fjrhpb2crics3dpcv7prl8lj";
-  };
+  main_mk = lbf."mk/main.mk";
+  common_mk = lbf."mk/common.mk";
+  builtins_mk = lbf."mk/builtins.mk";
 
   patches = [
     # mes libc does not have locale support
-    (fetchurl {
-      url = "${liveBootstrap}/patches/mes-libc.patch";
-      sha256 = "0zksdjf6zbb3p4hqg6plq631y76hhhgab7kdvf7cnpk8bcykn12z";
-    })
+    lbf."patches/mes-libc.patch"
     # int name, namelen; is wrong for mes libc, it is char* name, so we modify tinycc
     # to reflect this.
-    (fetchurl {
-      url = "${liveBootstrap}/patches/tinycc.patch";
-      sha256 = "042d2kr4a8klazk1hlvphxr6frn4mr53k957aq3apf6lbvrjgcj2";
-    })
+    lbf."patches/tinycc.patch"
     # add ifdef's for features we don't want
-    (fetchurl {
-      url = "${liveBootstrap}/patches/missing-defines.patch";
-      sha256 = "1q0k1kj5mrvjkqqly7ki5575a5b3hy1ywnmvhrln318yh67qnkj4";
-    })
+    lbf."patches/missing-defines.patch"
     # mes libc + setting locale = not worky
-    (fetchurl {
-      url = "${liveBootstrap}/patches/locale.patch";
-      sha256 = "1p1q1slhafsgj8x4k0dpn9h6ryq5fwfx7dicbbxhldbw7zvnnbx9";
-    })
+    lbf."patches/locale.patch"
     # We do not have /dev at this stage of the bootstrap, including /dev/tty
-    (fetchurl {
-      url = "${liveBootstrap}/patches/dev-tty.patch";
-      sha256 = "1315slv5f7ziajqyxg4jlyanf1xwd06xw14y6pq7xpm3jzjk55j9";
-    })
+    lbf."patches/dev-tty.patch"
   ];
 in
 kaem.runCommand "${pname}-${version}" {
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bzip2/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/bzip2/default.nix
index 84fb7a0a1b73..0a69a315ba8d 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bzip2/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bzip2/default.nix
@@ -5,6 +5,7 @@
 , gnumake
 , gnupatch
 , gzip
+, live-bootstrap
 }:
 let
   pname = "bzip2";
@@ -15,14 +16,19 @@ let
     sha256 = "0s92986cv0p692icqlw1j42y9nld8zd83qwhzbqd61p1dqbh6nmb";
   };
 
+  # Thanks to the live-bootstrap project!
+  # See https://github.com/fosslinux/live-bootstrap/blob/87e9d7db9d22b400d1c05247254ac39ee2577e80/sysa/bzip-1.0.8/bzip-1.0.8.kaem
+  lbf = live-bootstrap.packageFiles {
+    commit = "87e9d7db9d22b400d1c05247254ac39ee2577e80";
+    parent = "sysa";
+    inherit pname version;
+  };
+
   patches = [
     # mes libc has no time support, so we remove that.
     # It also does not have fch{own,mod}, which we don't care about in the bootstrap
     # anyway, so we can null-op those calls.
-    (fetchurl {
-      url = "https://github.com/fosslinux/live-bootstrap/raw/87e9d7db9d22b400d1c05247254ac39ee2577e80/sysa/bzip2-1.0.8/patches/mes-libc.patch";
-      sha256 = "14dciwib28h413skzfkh7samzh8x87dmwhldyxxphff04pvl1j3c";
-    })
+    lbf."patches/mes-libc.patch"
   ];
 in
 bash.runCommand "${pname}-${version}" {
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix
index eb4fe9bcf993..d8b74e688b48 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix
@@ -4,6 +4,7 @@
 , tinycc
 , gnumake
 , gnupatch
+, live-bootstrap
 }:
 let
   pname = "coreutils";
@@ -16,58 +17,35 @@ let
 
   # Thanks to the live-bootstrap project!
   # See https://github.com/fosslinux/live-bootstrap/blob/a8752029f60217a5c41c548b16f5cdd2a1a0e0db/sysa/coreutils-5.0/coreutils-5.0.kaem
-  liveBootstrap = "https://github.com/fosslinux/live-bootstrap/raw/a8752029f60217a5c41c548b16f5cdd2a1a0e0db/sysa/coreutils-5.0";
-
-  makefile = fetchurl {
-    url = "${liveBootstrap}/mk/main.mk";
-    sha256 = "0njg4xccxfqrslrmlb8ls7h6hlnfmdx42nvxwmca8flvczwrplfd";
+  lbf = live-bootstrap.packageFiles {
+    commit = "a8752029f60217a5c41c548b16f5cdd2a1a0e0db";
+    parent = "sysa";
+    inherit pname version;
   };
 
+  makefile = lbf."mk/main.mk";
+
   patches = [
     # modechange.h uses functions defined in sys/stat.h, so we need to move it to
     # after sys/stat.h include.
-    (fetchurl {
-      url = "${liveBootstrap}/patches/modechange.patch";
-      sha256 = "04xa4a5w2syjs3xs6qhh8kdzqavxnrxpxwyhc3qqykpk699p3ms5";
-    })
+    lbf."patches/modechange.patch"
     # mbstate_t is a struct that is required. However, it is not defined by mes libc.
-    (fetchurl {
-      url = "${liveBootstrap}/patches/mbstate.patch";
-      sha256 = "0rz3c0sflgxjv445xs87b83i7gmjpl2l78jzp6nm3khdbpcc53vy";
-    })
+    lbf."patches/mbstate.patch"
     # strcoll() does not exist in mes libc, change it to strcmp.
-    (fetchurl {
-      url = "${liveBootstrap}/patches/ls-strcmp.patch";
-      sha256 = "0lx8rz4sxq3bvncbbr6jf0kyn5bqwlfv9gxyafp0541dld6l55p6";
-    })
+    lbf."patches/ls-strcmp.patch"
     # getdate.c is pre-compiled from getdate.y
     # At this point we don't have bison yet and in any case getdate.y does not
     # compile when generated with modern bison.
-    (fetchurl {
-      url = "${liveBootstrap}/patches/touch-getdate.patch";
-      sha256 = "1xd3z57lvkj7r8vs5n0hb9cxzlyp58pji7d335snajbxzwy144ma";
-    })
+    lbf."patches/touch-getdate.patch"
     # touch: add -h to change symlink timestamps, where supported
-    (fetchurl {
-      url = "${liveBootstrap}/patches/touch-dereference.patch";
-      sha256 = "0wky5r3k028xwyf6g6ycwqxzc7cscgmbymncjg948vv4qxsxlfda";
-    })
+    lbf."patches/touch-dereference.patch"
     # strcoll() does not exist in mes libc, change it to strcmp.
-    (fetchurl {
-      url = "${liveBootstrap}/patches/expr-strcmp.patch";
-      sha256 = "19f31lfsm1iwqzvp2fyv97lmqg4730prfygz9zip58651jf739a9";
-    })
+    lbf."patches/expr-strcmp.patch"
     # strcoll() does not exist in mes libc, change it to strcmp.
     # hard_LC_COLLATE is used but not declared when HAVE_SETLOCALE is unset.
-    (fetchurl {
-      url = "${liveBootstrap}/patches/sort-locale.patch";
-      sha256 = "0bdch18mpyyxyl6gyqfs0wb4pap9flr11izqdyxccx1hhz0a2i6c";
-    })
+    lbf."patches/sort-locale.patch"
     # don't assume fopen cannot return stdin or stdout.
-    (fetchurl {
-      url = "${liveBootstrap}/patches/uniq-fopen.patch";
-      sha256 = "0qs6shyxl9j4h34v5j5sgpxrr4gjfljd2hxzw416ghwc3xzv63fp";
-    })
+    lbf."patches/uniq-fopen.patch"
   ];
 in
 kaem.runCommand "${pname}-${version}" {
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 6659be076f59..c311d954848b 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -64,6 +64,7 @@ lib.makeScope
     tinycc-mes = lib.recurseIntoAttrs (callPackage ./tinycc/mes.nix { });
 
     inherit (callPackage ./utils.nix { }) derivationWithMeta writeTextFile writeText;
+    live-bootstrap = callPackage ./live-bootstrap { };
 
     test = kaem.runCommand "minimal-bootstrap-test" {} ''
       echo ${bash_2_05.tests.get-version}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/default.nix
index b2899961dfa2..0b150f98dfa6 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/default.nix
@@ -3,6 +3,7 @@
 , bash
 , tinycc
 , gnumake
+, live-bootstrap
 }:
 let
   pname = "gnugrep";
@@ -14,11 +15,15 @@ let
   };
 
   # Thanks to the live-bootstrap project!
-  # See https://github.com/fosslinux/live-bootstrap/blob/1bc4296091c51f53a5598050c8956d16e945b0f5/sysa/grep-2.4
-  makefile = fetchurl {
-    url = "https://github.com/fosslinux/live-bootstrap/raw/1bc4296091c51f53a5598050c8956d16e945b0f5/sysa/grep-2.4/mk/main.mk";
-    sha256 = "08an9ljlqry3p15w28hahm6swnd3jxizsd2188przvvsj093j91k";
+  # See https://github.com/fosslinux/live-bootstrap/blob/1bc4296091c51f53a5598050c8956d16e945b0f5/sysa/grep-2.4/grep-2.4.kaem
+  lbf = live-bootstrap.packageFiles {
+    commit = "1bc4296091c51f53a5598050c8956d16e945b0f5";
+    parent = "sysa";
+    pname = "grep";
+    inherit version;
   };
+
+  makefile = lbf."mk/main.mk";
 in
 bash.runCommand "${pname}-${version}" {
   inherit pname version;
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnused/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnused/default.nix
index b6b1f9f198c7..1a599892d736 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnused/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnused/default.nix
@@ -3,6 +3,7 @@
 , bash
 , tinycc
 , gnumake
+, live-bootstrap
 }:
 let
   pname = "gnused";
@@ -16,10 +17,14 @@ let
 
   # Thanks to the live-bootstrap project!
   # See https://github.com/fosslinux/live-bootstrap/blob/1bc4296091c51f53a5598050c8956d16e945b0f5/sysa/sed-4.0.9/sed-4.0.9.kaem
-  makefile = fetchurl {
-    url = "https://github.com/fosslinux/live-bootstrap/raw/1bc4296091c51f53a5598050c8956d16e945b0f5/sysa/sed-4.0.9/mk/main.mk";
-    sha256 = "0w1f5ri0g5zla31m6l6xyzbqwdvandqfnzrsw90dd6ak126w3mya";
+  lbf = live-bootstrap.packageFiles {
+    commit = "1bc4296091c51f53a5598050c8956d16e945b0f5";
+    parent = "sysa";
+    pname = "sed";
+    inherit version;
   };
+
+  makefile = lbf."mk/main.mk";
 in
 bash.runCommand "${pname}-${version}" {
   inherit pname version;
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/live-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/live-bootstrap/default.nix
new file mode 100644
index 000000000000..ed574b83fdbe
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/live-bootstrap/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, fetchurl
+, sources ? import ./sources.nix
+}:
+let
+  # inherit (sources) targetCommit files;
+  pname = "live-bootstrap";
+  buildURL = commit: file: "https://github.com/fosslinux/${pname}/raw/${commit}/${file}";
+  # keep name inline with fetch-sources.py so they're found in the store rather than re-fetched
+  # note: doesn't affect getting the right sha
+  # e.g. /nix/store/3425qxmzdw3q3yarx4jcqcslair5dvd5-live-bootstrap-1bc4296-sysa-gzip-1.2.4-mk-main.mk
+  buildName = commit: file: "${pname}-${builtins.substring 0 7 commit}-${lib.replaceStrings ["/"] ["-"] file}";
+  fileFetcher = commit: file: sha256: fetchurl {
+    name = buildName commit file;
+    url = buildURL commit file;
+    inherit sha256;
+  };
+  fetchedFiles = lib.mapAttrs
+    (commit: files: lib.mapAttrs
+      (fileName: sha256:
+        fileFetcher commit fileName sha256
+      )
+      files)
+    sources;
+in
+rec {
+  getSubsetOfFiles = files: prefix:
+    # trim prefix from filtered files
+    lib.mapAttrs'
+      (n: v: lib.nameValuePair (lib.removePrefix prefix n) v)
+      # filter files with a matching prefix
+      (lib.filterAttrs
+        (n: _: lib.hasPrefix prefix n)
+        files);
+  packageFiles = { commit, parent, pname, version, files ? fetchedFiles }:
+    getSubsetOfFiles fetchedFiles.${commit} "${parent}/${pname}-${version}/";
+  files = fetchedFiles;
+}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/live-bootstrap/fetch-sources.py b/pkgs/os-specific/linux/minimal-bootstrap/live-bootstrap/fetch-sources.py
new file mode 100755
index 000000000000..3f8138207eab
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/live-bootstrap/fetch-sources.py
@@ -0,0 +1,166 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p python3 nix
+
+# Generate a sources.nix based on an input nix file
+# It will either fill in missing hashes or fully re-fetch hashes (regen)
+# You can safely output to the same file you've input as it's read before rewriting
+#
+# If you don't provide an input (`--input <INPUT_FILE>`) the script will look next to itself
+#
+# The input nix file should be in the format:
+# {
+#   "<COMMIT>" {
+#     "<FILE_PATH>": "<HASH>";
+#     "<FILE_PATH>": "";
+#   };
+#   "<COMMIT>" {
+#     "<FILE_PATH>": "<HASH>";
+#     "<FILE_PATH>": "";
+#   };
+# }
+#
+# Examples:
+#   ./fetch-sources.nix > sources.nix
+#   ./fetch-sources.nix -i otherfile.nix > sources.nix
+#   ./fetch-sources.nix --refresh > sources.nix
+# See also --help
+
+import argparse
+import concurrent.futures
+import json
+import os
+from functools import partial
+import sys
+
+ERR = "FAILED TO FETCH"
+
+def log(*args, **kwargs):
+  print(*args, file=sys.stderr, **kwargs)
+
+def fetch_file(commit, filepath):
+  url = "https://github.com/fosslinux/live-bootstrap/raw/{0}/{1}".format(commit, filepath)
+  name = "source"
+  # keep inline with default.nix so they're found in the store rather than re-fetched
+  # note: doesn't affect getting the right sha
+  # e.g. /nix/store/3425qxmzdw3q3yarx4jcqcslair5dvd5-live-bootstrap-1bc4296-sysa-gzip-1.2.4-mk-main.mk
+  name = "{pname}-${short_commit}-{file}".format(
+    pname="live-bootstrap",
+    # get all letters to n-1
+    short_commit=commit[:8],
+    file=filepath.replace("/", "-")
+  )
+  prefix = "{0}@{1}:".format(commit, filepath)
+  log(prefix, "fetching")
+  stream = os.popen("nix-prefetch-url {0} --type sha256 --name {1}".format(url, name))
+  # strip trailing newline
+  output = stream.read().strip()
+  if len(output) == 0:
+    log(prefix, "failed, setting to", ERR)
+    return filepath, ERR
+  log(prefix, "done")
+  return filepath, output
+
+def return_empty(dictionary):
+  return {k: v for k, v in dictionary.items() if len(v) == 0}
+
+def fetch_files_for_commit(regen, source_dict):
+  commit, files_dict = source_dict
+  result = {}
+  # pre-feed function the commit
+  ff = partial(fetch_file, commit)
+  # if we're not doing a full regeneration filter out just the files we need to fetch
+  to_process = files_dict if regen else return_empty(files_dict)
+  # concurrently fetch hashes for all files
+  with concurrent.futures.ProcessPoolExecutor() as executor:
+    for key, new_value in executor.map(ff, to_process.keys()):
+      # add results to our result dict
+      result[key] = new_value
+  return commit, result
+
+def fetch_sources(regen, sources):
+  result = {}
+  # pre-feed function regen
+  fffc = partial(fetch_files_for_commit, regen)
+  with concurrent.futures.ProcessPoolExecutor() as executor:
+    for key, new_value in executor.map(fffc, sources.items()):
+      result[key] = new_value
+  return result
+
+def update_sources(old, new):
+  merged = {}
+  for commit, sources in new.items():
+    for filename, hash_value in sources.items():
+      old[commit][filename] = hash_value
+  return old
+
+def process_to_nix(full):
+  string = """# This file is generated by ./fetch-sources.py.
+# Do not edit apart from in the ways outlined below:
+#
+# `./fetch-sources.py <INPUT_FILE>` writes to STDOUT but you can
+# safely output over the existing sources.nix
+#
+# To add a new file:
+# 1. Put the filepath and an empty hash
+# 2. Run the script and it will populate that hash
+# 3. If a file does not exist on that commit the hash will be set to
+#    "{0}" which will break fetching to make the issue known
+#
+# To re-fetch/refresh all hashes:
+# 1. Run `./fetch-sources.sh <INPUT_FILE> --regen > <OUTPUT_FILE>`
+#
+# !!! Any other changes will not be persisted to the output !!!
+{{
+""".format(ERR)
+  for commit, sources in full.items():
+    string += '  "{0}" = {{\n'.format(commit)
+    for filename, hash_value in sources.items():
+      string += '    "{0}" = "{1}";\n'.format(filename, hash_value)
+    string += "  };\n"
+  # print adds newline
+  string += "}"
+  return string
+
+def order_dict(dictionary):
+  return {k: order_dict(v) if isinstance(v, dict) else v
+      for k, v in sorted(dictionary.items())}
+
+
+def main(args):
+  script_dir = os.path.dirname(os.path.realpath(__file__))
+  input_file = args.input or script_dir + "/sources.nix"
+  stream = os.popen("nix-instantiate --eval --strict {0} --json".format(input_file))
+  output = stream.read()
+
+  output_dict = json.loads(output)
+  regen = args.regen
+  if regen:
+    log("updating all hashes")
+  else:
+    log("updating only missing hashes")
+  # start concurrently fetching sources
+  new_sources = fetch_sources(regen, output_dict)
+  # squash together the old sources with the updates
+  merged_sources = update_sources(output_dict, new_sources)
+  # empty log to stderr to split stderr from stdout, makes it a bit more readable
+  log()
+  # format our ordered resulting sources
+  output = process_to_nix(order_dict(merged_sources))
+  print()
+  script_dir
+  if args.overwrite:
+    f = open(script_dir + "/sources.nix", "w")
+    # write and account for missing the free newline from print
+    f.write(output + "\n")
+    f.close()
+  else:
+    print(output)
+
+
+if __name__ == '__main__':
+  parser = argparse.ArgumentParser()
+  parser.add_argument("-r", "--regen", help="Regenerate all hashes", action=argparse.BooleanOptionalAction)
+  parser.add_argument("-o", "--overwrite", help="Overwrite sources.nix relative to the script", action=argparse.BooleanOptionalAction)
+  parser.add_argument("-i", "--input", help="Input sources.nix", nargs='?', type=str)
+  args = parser.parse_args()
+  main(args)
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/live-bootstrap/sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/live-bootstrap/sources.nix
new file mode 100644
index 000000000000..af706b23d100
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/live-bootstrap/sources.nix
@@ -0,0 +1,44 @@
+# This file is generated by ./fetch-sources.py.
+# Do not edit apart from in the ways outlined below:
+#
+# `./fetch-sources.py <INPUT_FILE>` writes to STDOUT but you can
+# safely output over the existing sources.nix
+#
+# To add a new file:
+# 1. Put the filepath and an empty hash
+# 2. Run the script and it will populate that hash
+# 3. If a file does not exist on that commit the hash will be set to
+#    "FAILED TO FETCH" which will break fetching to make the issue known
+#
+# To re-fetch/refresh all hashes:
+# 1. Run `./fetch-sources.sh <INPUT_FILE> --regen > <OUTPUT_FILE>`
+#
+# !!! Any other changes will not be persisted to the output !!!
+{
+  "1bc4296091c51f53a5598050c8956d16e945b0f5" = {
+    "sysa/bash-2.05b/mk/builtins.mk" = "0939dy5by1xhfmsjj6w63nlgk509fjrhpb2crics3dpcv7prl8lj";
+    "sysa/bash-2.05b/mk/common.mk" = "09rigxxf85p2ybnq248sai1gdx95yykc8jmwi4yjx389zh09mcr8";
+    "sysa/bash-2.05b/mk/main.mk" = "0hj29q3pq3370p18sxkpvv9flb7yvx2fs96xxlxqlwa8lkimd0j4";
+    "sysa/bash-2.05b/patches/dev-tty.patch" = "1315slv5f7ziajqyxg4jlyanf1xwd06xw14y6pq7xpm3jzjk55j9";
+    "sysa/bash-2.05b/patches/locale.patch" = "1p1q1slhafsgj8x4k0dpn9h6ryq5fwfx7dicbbxhldbw7zvnnbx9";
+    "sysa/bash-2.05b/patches/mes-libc.patch" = "0zksdjf6zbb3p4hqg6plq631y76hhhgab7kdvf7cnpk8bcykn12z";
+    "sysa/bash-2.05b/patches/missing-defines.patch" = "1q0k1kj5mrvjkqqly7ki5575a5b3hy1ywnmvhrln318yh67qnkj4";
+    "sysa/bash-2.05b/patches/tinycc.patch" = "042d2kr4a8klazk1hlvphxr6frn4mr53k957aq3apf6lbvrjgcj2";
+    "sysa/grep-2.4/mk/main.mk" = "08an9ljlqry3p15w28hahm6swnd3jxizsd2188przvvsj093j91k";
+    "sysa/sed-4.0.9/mk/main.mk" = "0w1f5ri0g5zla31m6l6xyzbqwdvandqfnzrsw90dd6ak126w3mya";
+  };
+  "87e9d7db9d22b400d1c05247254ac39ee2577e80" = {
+    "sysa/bzip2-1.0.8/patches/mes-libc.patch" = "14dciwib28h413skzfkh7samzh8x87dmwhldyxxphff04pvl1j3c";
+  };
+  "a8752029f60217a5c41c548b16f5cdd2a1a0e0db" = {
+    "sysa/coreutils-5.0/mk/main.mk" = "0njg4xccxfqrslrmlb8ls7h6hlnfmdx42nvxwmca8flvczwrplfd";
+    "sysa/coreutils-5.0/patches/expr-strcmp.patch" = "19f31lfsm1iwqzvp2fyv97lmqg4730prfygz9zip58651jf739a9";
+    "sysa/coreutils-5.0/patches/ls-strcmp.patch" = "0lx8rz4sxq3bvncbbr6jf0kyn5bqwlfv9gxyafp0541dld6l55p6";
+    "sysa/coreutils-5.0/patches/mbstate.patch" = "0rz3c0sflgxjv445xs87b83i7gmjpl2l78jzp6nm3khdbpcc53vy";
+    "sysa/coreutils-5.0/patches/modechange.patch" = "04xa4a5w2syjs3xs6qhh8kdzqavxnrxpxwyhc3qqykpk699p3ms5";
+    "sysa/coreutils-5.0/patches/sort-locale.patch" = "0bdch18mpyyxyl6gyqfs0wb4pap9flr11izqdyxccx1hhz0a2i6c";
+    "sysa/coreutils-5.0/patches/touch-dereference.patch" = "0wky5r3k028xwyf6g6ycwqxzc7cscgmbymncjg948vv4qxsxlfda";
+    "sysa/coreutils-5.0/patches/touch-getdate.patch" = "1xd3z57lvkj7r8vs5n0hb9cxzlyp58pji7d335snajbxzwy144ma";
+    "sysa/coreutils-5.0/patches/uniq-fopen.patch" = "0qs6shyxl9j4h34v5j5sgpxrr4gjfljd2hxzw416ghwc3xzv63fp";
+  };
+}
