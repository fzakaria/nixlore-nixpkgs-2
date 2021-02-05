From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] lib.sources.setName: init
Date: Fri, 05 Feb 2021 23:28:52 +0000
Message-ID: <112083.patch.b5cbaa5cbc46@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083/commits/b5cbaa5cbc46e9c911b48d5a9fe6cda95b74ea50
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't very new, but makes the functionality discoverable and
fits the new naming scheme.
---
 lib/sources.nix      | 3 +++
 lib/tests/sources.sh | 5 +++++
 2 files changed, 8 insertions(+)

diff --git a/lib/sources.nix b/lib/sources.nix
index 407829b547b0..fe6595278678 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -114,6 +114,8 @@ let
         satisfiesSubpathInvariant = src ? satisfiesSubpathInvariant && src.satisfiesSubpathInvariant;
       };
 
+  setName = name: src: cleanSourceWith { inherit name src; };
+
   # Filter sources by a list of regular expressions.
   #
   # E.g. `src = sourceByRegex ./my-subproject [".*\.py$" "^database.sql$"]`
@@ -258,6 +260,7 @@ in {
     sourceByRegex
     sourceFilesBySuffices
 
+    setName
     trace
     ;
 }
diff --git a/lib/tests/sources.sh b/lib/tests/sources.sh
index 71fee719cb21..c50db11337c0 100755
--- a/lib/tests/sources.sh
+++ b/lib/tests/sources.sh
@@ -56,4 +56,9 @@ dir="$(nix eval --raw '(with import <nixpkgs/lib>; "${
 EOF
 ) || die "cleanSourceWith + cleanSource"
 
+dir="$(nix eval --raw '(with import <nixpkgs/lib>; with sources; "${
+  setName "anna" (cleanSource ./.)
+}")')"
+echo $dir | grep -- -anna >/dev/null || die "setName"
+
 echo >&2 tests ok
