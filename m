From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] minimal-bootstrap.gcc46-cxx: sort libtool archive members
Date: Sun, 13 Dec 2026 04:53:46 +0000
Message-ID: <601679.patch.b9cbe926f324@nixpkgs.nixlore.dev>
In-Reply-To: <601679@nixpkgs.nixlore.dev>
References: <601679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601679/commits/b9cbe926f324e857fee57113cac59fe3b05a5d77
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213045346.keRaoi9DGBm6LntppsyLz9-ELQkKeH7KRCqad1FTbUo@z>

---
 .../linux/minimal-bootstrap/gcc/4.6.cxx.nix           |  5 +++++
 .../gcc/libtool-sort-archive-members.patch            | 11 +++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gcc/libtool-sort-archive-members.patch

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix
index 3016e751e72f..c83da10c2f14 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/4.6.cxx.nix
@@ -53,6 +53,11 @@ let
   patches = [
     # Remove hardcoded NATIVE_SYSTEM_HEADER_DIR
     ./no-system-headers.patch
+
+    # libtool 2.2.7a links the archive members of a convenience library in the
+    # order find lists them, which depends on the file system, so
+    # libstdc++.a differs between builders
+    ./libtool-sort-archive-members.patch
   ];
 
   # config.sub was generated with outdated autotools, which get confused by
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/libtool-sort-archive-members.patch b/pkgs/os-specific/linux/minimal-bootstrap/gcc/libtool-sort-archive-members.patch
new file mode 100644
index 000000000000..3bad97c99c9d
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/libtool-sort-archive-members.patch
@@ -0,0 +1,11 @@
+--- a/ltmain.sh
++++ b/ltmain.sh
+@@ -2932,7 +2932,7 @@
+         func_extract_an_archive "$my_xdir" "$my_xabs"
+ 	;;
+       esac
+-      my_oldobjs="$my_oldobjs "`find $my_xdir -name \*.$objext -print -o -name \*.lo -print | $NL2SP`
++      my_oldobjs="$my_oldobjs "`find $my_xdir -name \*.$objext -print -o -name \*.lo -print | sort | $NL2SP`
+     done
+ 
+     func_extract_archives_result="$my_oldobjs"
