From: "Jack Michaud" <jack@lomz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betterlockscreen: 3.0.1 -> 3.1.0
Date: Tue, 18 May 2021 06:02:09 +0000
Message-ID: <123457.patch.d1a2274f68cc@nixpkgs.nixlore.dev>
In-Reply-To: <123457@nixpkgs.nixlore.dev>
References: <123457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123457/commits/d1a2274f68cc4805f362724e6a01f38723f20c1e
X-GitHub-Login: jack-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates to latest version that has some bugfixes.
https://github.com/pavanjadhaw/betterlockscreen/compare/3.0.1...3.1.0
---
 pkgs/misc/screensavers/betterlockscreen/default.nix  |  6 ++----
 .../betterlockscreen/replace-i3lock.patch            | 12 ------------
 2 files changed, 2 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/misc/screensavers/betterlockscreen/replace-i3lock.patch

diff --git a/pkgs/misc/screensavers/betterlockscreen/default.nix b/pkgs/misc/screensavers/betterlockscreen/default.nix
index 8d40df14616e..825f867fc626 100644
--- a/pkgs/misc/screensavers/betterlockscreen/default.nix
+++ b/pkgs/misc/screensavers/betterlockscreen/default.nix
@@ -5,19 +5,17 @@
 
 stdenv.mkDerivation rec {
   pname = "betterlockscreen";
-  version = "3.0.1";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "pavanjadhaw";
     repo = "betterlockscreen";
     rev = version;
-    sha256 = "0jc8ifb69shmd0avx6vny4m1w5dfxkkf5vnm7qcrmc8yflb0s3z6";
+    sha256 = "14vkgdzw7mprjsvmhm3aav8gds73ngn2xxij4syq7l1mhk701wak";
   };
 
   nativeBuildInputs = [ makeWrapper ];
 
-  patches = [ ./replace-i3lock.patch ];
-
   installPhase =
     let
       PATH =
diff --git a/pkgs/misc/screensavers/betterlockscreen/replace-i3lock.patch b/pkgs/misc/screensavers/betterlockscreen/replace-i3lock.patch
deleted file mode 100644
index 3bbbfcfd613d..000000000000
--- a/pkgs/misc/screensavers/betterlockscreen/replace-i3lock.patch
+++ /dev/null
@@ -1,12 +0,0 @@
---- a/betterlockscreen
-+++ b/betterlockscreen
-@@ -76,7 +76,7 @@ prelock() {
- lock() {
- 	#$1 image path
- 
--	i3lock \
-+	i3lock-color \
- 		-t -i "$1" \
- 		--timepos='x+110:h-70' \
- 		--datepos='x+43:h-45' \
-
