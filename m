From: "Michael" <mkt@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ytfzf: 1.1.1 -> 1.1.2
Date: Sat, 03 Apr 2021 11:09:05 +0000
Message-ID: <118393.patch.44d626172f9a@nixpkgs.nixlore.dev>
In-Reply-To: <118393@nixpkgs.nixlore.dev>
References: <118393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118393/commits/44d626172f9a9285d96cdb45c5ae3c543d777fc7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ytfzf/default.nix     |  4 ++--
 pkgs/tools/misc/ytfzf/no-update.patch | 12 ++++++------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/ytfzf/default.nix b/pkgs/tools/misc/ytfzf/default.nix
index df369147d342..6129fd4b9dad 100644
--- a/pkgs/tools/misc/ytfzf/default.nix
+++ b/pkgs/tools/misc/ytfzf/default.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ytfzf";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "pystardust";
     repo = "ytfzf";
     rev = "v${version}";
-    sha256 = "sha256-286rN3g6leSnbZZ0VjWl43nhBAMPJDUMv7DhgVTsjKw=";
+    sha256 = "09az557479d3s1my46d2w86ndkvs2xi127kaw0csag0wlq2qq10p";
   };
 
   patches = [
diff --git a/pkgs/tools/misc/ytfzf/no-update.patch b/pkgs/tools/misc/ytfzf/no-update.patch
index 13e57abb496b..70a6995b0c4d 100644
--- a/pkgs/tools/misc/ytfzf/no-update.patch
+++ b/pkgs/tools/misc/ytfzf/no-update.patch
@@ -1,13 +1,13 @@
 diff --git a/ytfzf b/ytfzf
-index f7871c7..179c836 100755
+index 42f41c0..f75f5cb 100755
 --- a/ytfzf
 +++ b/ytfzf
-@@ -829,23 +829,8 @@ send_notify () {
+@@ -892,23 +892,8 @@ send_notify () {
  }
  
  update_ytfzf () {
--	local branch="$1"
--	local updatefile="/tmp/ytfzf-update"
+-	branch="$1"
+-	updatefile="/tmp/ytfzf-update"
 -	curl -L "https://raw.githubusercontent.com/pystardust/ytfzf/$branch/ytfzf" -o "$updatefile"
 -
 -	if sed -n '1p' < "$updatefile" | grep -q '#!/bin/sh' ; then
@@ -23,8 +23,8 @@ index f7871c7..179c836 100755
 -
 -	rm "$updatefile"
 -	exit
-+	printf "%bUpdates have to be installed through Nix.%b\n" "$c_red" "$c_reset"
-+	exit 1
++ 	printf "%bUpdates have to be installed through Nix.%b\n" "$c_red" "$c_reset"
++ 	exit 1
  }
  
  scrape_subscriptions () {
