From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betterlockscreen: readd patch for i3color
Date: Wed, 26 May 2021 08:57:17 +0000
Message-ID: <124473.patch.8f23eb073a81@nixpkgs.nixlore.dev>
In-Reply-To: <124473@nixpkgs.nixlore.dev>
References: <124473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124473/commits/8f23eb073a814df9322a44c1484585d267f7d10e
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/screensavers/betterlockscreen/default.nix |  2 ++
 .../betterlockscreen/replace-i3lock.patch          | 14 ++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/misc/screensavers/betterlockscreen/replace-i3lock.patch

diff --git a/pkgs/misc/screensavers/betterlockscreen/default.nix b/pkgs/misc/screensavers/betterlockscreen/default.nix
index 287db1086977..127344193d84 100644
--- a/pkgs/misc/screensavers/betterlockscreen/default.nix
+++ b/pkgs/misc/screensavers/betterlockscreen/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  patches = [ ./replace-i3lock.patch ];
+
   installPhase =
     let
       PATH =
diff --git a/pkgs/misc/screensavers/betterlockscreen/replace-i3lock.patch b/pkgs/misc/screensavers/betterlockscreen/replace-i3lock.patch
new file mode 100644
index 000000000000..439c3561f960
--- /dev/null
+++ b/pkgs/misc/screensavers/betterlockscreen/replace-i3lock.patch
@@ -0,0 +1,14 @@
+diff --git a/betterlockscreen b/betterlockscreen
+index 6dd06e0..746d820 100755
+--- a/betterlockscreen
++++ b/betterlockscreen
+@@ -87,7 +87,7 @@ prelock() {
+ lock() {
+ 	#$1 image path
+ 
+-	i3lock \
++	i3lock-color \
+ 		-c 00000000 \
+ 		-t -i "$1" \
+ 		--timepos='x+110:h-70' \
+
