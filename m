From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locate-dominating-file: init 0.0.1
Date: Sun, 29 Jan 2023 04:19:22 +0000
Message-ID: <210256.c1407557694@nixpkgs.nixlore.dev>
In-Reply-To: <210256@nixpkgs.nixlore.dev>
References: <210256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210256#issuecomment-1407557694
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @roman :)

Nix/nixpkgs doesn't natively understand dependencies in shell scripts, so a straightforward packaging approach like this one leaves the script to pull them out of the user/system environment via PATH. Sometimes that can mean the dependencies aren't available, but it can also mean unexpected versions get pulled in.

While it looks like NixOS systems include GNU `getopt` by default, macOS doesn't and will just pull in the system's default BSD getopt (unless maybe the user has explicitly added the getopt package to their system/user packages). In practice, that looks like:
```console
$ result/bin/locate-dominating-file --help
getopt: illegal option -- n
```
There are a lot of approaches to fixing this, but they basically all boil down to:
- Build a wrapper script that sets or appends the right dependencies before invoking the executable. One easy way to do this is with `makeWrapper` ([doc](https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper)).
- Directly patch the dependencies in the script so that they refer to store paths. When they already know what the dependencies are or the script is short enough to audit, some people patch them with sed, awk, substituteInPlace, or patsh.

`makeWrapper` may be fine in your case since this is your own package and you'll probably always know what all needs to get replaced.

I also develop resholve ([doc](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/misc/resholve/README.md)) for the purpose of ferreting out and patching unspecified dependencies in shell scripts by blocking the build until they're all present. Here's an [example of how to do that](https://github.com/abathur/nixpkgs/commit/a452eb84ec159e94a098eed47b01d3cfc2df034b).

And here's a diff to show how it would change the script
```diff
diff --git a/result/bin/locate-dominating-file b/result-resholved/bin/locate-dominating-file
index 9380ad3b935..6aa3a59468f 100755
--- a/result/bin/locate-dominating-file
+++ b/result-resholved/bin/locate-dominating-file
@@ -3,7 +3,7 @@
 set -euo pipefail
 
 usage() {
-  >&2 cat <<HERE
+  >&2 /nix/store/aldzp4nyc8bh298rdn322vjkbl0rhzvd-coreutils-9.1/bin/cat <<HERE
 Usage:
   locate-dominating-file file|dir [options]
 
@@ -26,7 +26,7 @@ HERE
   exit 2
 }
 
-PARSED_ARGUMENTS="$(getopt -a -n "$(basename "$0")" -o h --long help,print-dir,no-print -- "$@")"
+PARSED_ARGUMENTS="$(/nix/store/qrkz3wlz2yhs1mz1h3hd0kjdr2xwxjwp-getopt-1.1.6/bin/getopt -a -n "$(/nix/store/aldzp4nyc8bh298rdn322vjkbl0rhzvd-coreutils-9.1/bin/basename "$0")" -o h --long help,print-dir,no-print -- "$@")"
 
 VALID_ARGUMENTS=$?
 if [ "$VALID_ARGUMENTS" != "0" ]; then
@@ -63,9 +63,9 @@ locate_dominating_file () {
         if [[ "$NO_PRINT" -eq 1 ]]; then
             true
         elif [[ "$PRINT_FILE" -eq 1 ]]; then
-            echo "$(realpath "$directory")/$FILE_NAME"
+            echo "$(/nix/store/aldzp4nyc8bh298rdn322vjkbl0rhzvd-coreutils-9.1/bin/realpath "$directory")/$FILE_NAME"
         else
-            echo "$(realpath "$directory")"
+            echo "$(/nix/store/aldzp4nyc8bh298rdn322vjkbl0rhzvd-coreutils-9.1/bin/realpath "$directory")"
         fi
         exit 0
     fi
@@ -76,3 +76,10 @@ locate_dominating_file () {
 }
 
 locate_dominating_file
+
+### resholve directives (auto-generated) ## format_version: 3
+# resholve: keep /nix/store/aldzp4nyc8bh298rdn322vjkbl0rhzvd-coreutils-9.1/bin/basename
+# resholve: keep /nix/store/aldzp4nyc8bh298rdn322vjkbl0rhzvd-coreutils-9.1/bin/cat
+# resholve: keep /nix/store/aldzp4nyc8bh298rdn322vjkbl0rhzvd-coreutils-9.1/bin/realpath
+# resholve: keep /nix/store/qrkz3wlz2yhs1mz1h3hd0kjdr2xwxjwp-getopt-1.1.6/bin/getopt
+
```
With the GNU getopt directly used in the script, it'll work on macOS:
```console
$ result-resholved/bin/locate-dominating-file --help
Usage:
  locate-dominating-file file|dir [options]

  Outputs the closest parent directory containing the given file or directory
  name. If it doesn't find file that matches the name, the program exits with
  status code 1.

OPTIONS
  --print-dir  print directory name without file
  --no-print   do not print any message
  --help       prints this message

EXAMPLE

  $ cd /home/roman/my-project/src/internal/lib
  $ locate-dominating-file .env.sh
  => /home/roman/my-project/.env.sh
```
