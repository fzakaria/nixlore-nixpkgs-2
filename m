From: "Philipp" <philipp+dev@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] elementary-files: build with vala_0_48;
Date: Wed, 05 Aug 2020 12:10:03 +0000
Message-ID: <94711.patch.97b464628268@nixpkgs.nixlore.dev>
In-Reply-To: <94711@nixpkgs.nixlore.dev>
References: <94711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94711/commits/97b4646282688c64e12baf7b430d03106669d3f2
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #94707
---
 pkgs/desktops/pantheon/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/pantheon/default.nix b/pkgs/desktops/pantheon/default.nix
index b545a69e4247..940b46ddba3b 100644
--- a/pkgs/desktops/pantheon/default.nix
+++ b/pkgs/desktops/pantheon/default.nix
@@ -49,7 +49,9 @@ lib.makeScope pkgs.newScope (self: with self; {
 
   elementary-dock = callPackage ./apps/elementary-dock { };
 
-  elementary-files = callPackage ./apps/elementary-files { };
+  elementary-files = callPackage ./apps/elementary-files {
+    vala = vala_0_48;
+  };
 
   elementary-feedback = callPackage ./apps/elementary-feedback { };
 
@@ -199,6 +201,7 @@ lib.makeScope pkgs.newScope (self: with self; {
   ### ALIASES
 
   inherit (pkgs) vala; # added 2019-10-10
+  inherit (pkgs) vala_0_48; #added for issue #94707
 
   cerbere = throw "Cerbere is now obsolete https://github.com/elementary/cerbere/releases/tag/2.5.1.";
 
