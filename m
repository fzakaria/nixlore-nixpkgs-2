From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.thunar: patch code execution vulnerability
Date: Sun, 09 May 2021 20:09:32 +0000
Message-ID: <122384.patch.40d797e764b0@nixpkgs.nixlore.dev>
In-Reply-To: <122384@nixpkgs.nixlore.dev>
References: <122384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122384/commits/40d797e764b0700dd7250fcf48a8bbd4271ca979
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When called with a regular file as command line argument, Thunar
would delegate to some other program without user confirmation
based on the file type. This could be exploited to trigger code
execution in a chain of vulnerabilities.

The patch for the vulnerability introduced a regression, which is why we
apply a second patch.

Both can be removed when thunar>=4.17.3.

https://www.openwall.com/lists/oss-security/2021/05/09/2
---
 pkgs/desktops/xfce/core/thunar/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/desktops/xfce/core/thunar/default.nix b/pkgs/desktops/xfce/core/thunar/default.nix
index e220e29f3edc..74df8061c29c 100644
--- a/pkgs/desktops/xfce/core/thunar/default.nix
+++ b/pkgs/desktops/xfce/core/thunar/default.nix
@@ -1,5 +1,6 @@
 { mkXfceDerivation
 , lib
+, fetchpatch
 , docbook_xsl
 , exo
 , gdk-pixbuf
@@ -44,6 +45,16 @@ let unwrapped = mkXfceDerivation {
 
   patches = [
     ./thunarx_plugins_directory.patch
+    #  Dont execute files, passed via command line due to security risks, remove >=4.17.3
+    (fetchpatch {
+      url = "https://gitlab.xfce.org/xfce/thunar/-/commit/9165a61f95e43cc0b5abf9b98eee2818a0191e0b.patch";
+      sha256 = "1yi26xyyr6c0xsmrpvlk72v4szlmqhwz83q719afbq5yr3ycyd50";
+    })
+    # Regression: Activating Desktop Icon does not Use Default Application, remove >=4.17.3
+    (fetchpatch {
+      url = "https://gitlab.xfce.org/xfce/thunar/-/commit/3b54d9d7dbd7fd16235e2141c43a7f18718f5664.patch";
+      sha256 = "02xzpirgaq37fzsazzhnb80bqw1r4h71yhdy35pp50vs8wfb9al1";
+    })
   ];
 
   # the desktop file … is in an insecure location»
