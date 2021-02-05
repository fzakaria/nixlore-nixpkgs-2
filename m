From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] lib.sources.filter: init
Date: Fri, 05 Feb 2021 23:28:54 +0000
Message-ID: <112083.patch.e1a863c2ec14@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083/commits/e1a863c2ec147cd00c3fa8638cca8eb3b179d3ff
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix      |  2 ++
 lib/tests/sources.sh | 11 +++++++++++
 2 files changed, 13 insertions(+)

diff --git a/lib/sources.nix b/lib/sources.nix
index 4137a01515d2..33cc8186fd58 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -97,6 +97,7 @@ let
       filter = path: type: filter path type && orig.filter path type;
       name = if name != null then name else orig.name;
     };
+  _filter = fn: src: cleanSourceWith { filter = fn; inherit src; };
 
   # sources.union : Source -> Source -> Source
   # sources.union a b
@@ -382,4 +383,5 @@ in {
     trace
     union
     ;
+  filter = _filter;
 }
diff --git a/lib/tests/sources.sh b/lib/tests/sources.sh
index 8dc429d9a1c9..115c012406a6 100755
--- a/lib/tests/sources.sh
+++ b/lib/tests/sources.sh
@@ -47,6 +47,17 @@ dir="$(nix eval --raw '(with import <nixpkgs/lib>; "${
 EOF
 ) || die "cleanSourceWith 1"
 
+
+dir="$(nix eval --raw '(with import <nixpkgs/lib>; "${
+  sources.filter (path: type: ! hasSuffix ".bar" path) ./.
+}")')"
+(cd $dir; find) | sort -f | diff -U10 - <(cat <<EOF
+.
+./module.o
+./README.md
+EOF
+) || die "sources.filter"
+
 dir="$(nix eval --raw '(with import <nixpkgs/lib>; "${
   cleanSourceWith { src = cleanSource '"$work"'; filter = path: type: ! hasSuffix ".bar" path; }
 }")')"
