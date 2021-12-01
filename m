From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetch-kde-qt.sh: get sha256 from server
Date: Wed, 01 Dec 2021 10:49:50 +0000
Message-ID: <148121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148121
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why? - avoid unneeded downloads, make this script faster

how? - get sha256 checksums from server by appending `.sha256` to download url ([example](https://download.kde.org/stable/frameworks/5.85/attica-5.85.0.tar.xz.sha256))

rebase of #141876

diff vs 141876: remove $outputbase32
this was only needed for testing, to minimize diff versus the old srcs.nix files
```diff
--- a/maintainers/scripts/fetch-kde-qt.sh
+++ b/maintainers/scripts/fetch-kde-qt.sh
@@ -25,12 +25,6 @@ fetchfile="$basedir/fetch.sh"
 SRCS="$basedir/srcs.nix"
 srcsrel="$basedirrel/srcs.nix"
 
-# minimize diff. old hashes are base16
-# TODO remove this in future
-outputbase32=true
-if (echo "$basedirrel" | grep -E '^pkgs/development/libraries/qt-5/5\.(14|15)/?$' >/dev/null)
-then outputbase32=false; fi
-
 . "$fetchfile"
 
 echo "$BASE_URL" >/dev/null # throws 'unbound variable' when BASE_URL is not defined
@@ -79,9 +73,7 @@ csv=$(mktemp $tmptpl.csv)
 find . -type f -name '*.sha256' | while read sha256file; do
     src="${sha256file%.*}" # remove extension
     sha256=$(cat $sha256file | cut -d' ' -f1) # base16
-    if $outputbase32; then
-        sha256=$(nix-hash --type sha256 --to-base32 $sha256)
-    fi
+    sha256=$(nix-hash --type sha256 --to-base32 $sha256)
     # Sanitize file name
     filename=$(basename "$src" | tr '@' '_')
     nameVersion="${filename%.tar.*}"

```
exception: [nixpkgs/pkgs/development/libraries/qt-5/5.15/fetch.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/5.15/fetch.sh) gets sources from git

---
GitHub: https://github.com/NixOS/nixpkgs/pull/148121
base-commit: c8204403c51604739dfb4a35059d4a43906ffce9
