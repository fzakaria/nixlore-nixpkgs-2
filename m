From: "Samuel Tschiedel" <mukaobr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setJavaClassPath: don't set empty CLASSPATH
Date: Sun, 13 Dec 2026 17:04:52 +0000
Message-ID: <601930.patch.eefd1fecf64b@nixpkgs.nixlore.dev>
In-Reply-To: <601930@nixpkgs.nixlore.dev>
References: <601930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601930/commits/eefd1fecf64baabc17f4c565254712d9d7755a75
X-GitHub-Login: aisamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The statement marks `CLASSPATH` for export even when there are no jars
found, which causes `nix develop` (and `nix print-dev-env`) to export an
empty value:

```sh
$> env -u CLASSPATH nix print-dev-env --impure --expr \
     'let pkgs = import ./. {}; in pkgs.mkShell { packages = [ pkgs.setJavaClassPath ]; }' \
     | grep -E '^(export )?CLASSPATH(=|$)'
> CLASSPATH=''
> export CLASSPATH
```

As a side-effect, `CLASSPATH` is no longer considered `unset` by
operators such as `make`'s `?=`

Since 7a77629490189757cf53972181c7aac1bd6a5257, the hook now handles an
unset `CLASSPATH`, making the removed statement redundant anyway.
---
 pkgs/by-name/se/setJavaClassPath/set-java-classpath.sh | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/se/setJavaClassPath/set-java-classpath.sh b/pkgs/by-name/se/setJavaClassPath/set-java-classpath.sh
index 445fa56d61de..80ad49987f9d 100644
--- a/pkgs/by-name/se/setJavaClassPath/set-java-classpath.sh
+++ b/pkgs/by-name/se/setJavaClassPath/set-java-classpath.sh
@@ -1,8 +1,6 @@
 # This setup hook adds every JAR in the share/java subdirectories of
 # the build inputs to $CLASSPATH.
 
-export CLASSPATH
-
 addPkgToClassPath () {
     local jar
     for jar in $1/share/java/*.jar; do
