From: "Karl" <37496339+aquarial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] redshift-plasma-applet: update patchPhase to fix manual updates
Date: Wed, 21 Oct 2020 20:12:48 +0000
Message-ID: <101279.patch.3409675fac62@nixpkgs.nixlore.dev>
In-Reply-To: <101279@nixpkgs.nixlore.dev>
References: <101279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101279/commits/3409675fac62dde9c87a4b6c8cd59fe2195dbfde
X-GitHub-Login: aquarial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to patch every 'redshift' to ${redshift }/bin/redshift so
Nix can use the right binary

 -P     Reset existing gamma ramps before applying new color effect.

Add '-P' flag to redshiftOneTimeCommand because it doesn't
work on NixOS if it's not there (?). I'm not sure how it works
on Ubuntu like it is.

I tested this with a local override, and it works on kde.
---
 pkgs/applications/misc/redshift-plasma-applet/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/redshift-plasma-applet/default.nix b/pkgs/applications/misc/redshift-plasma-applet/default.nix
index c14eee398cee..25da257d9cf9 100644
--- a/pkgs/applications/misc/redshift-plasma-applet/default.nix
+++ b/pkgs/applications/misc/redshift-plasma-applet/default.nix
@@ -18,7 +18,9 @@ stdenv.mkDerivation {
       --replace "redshiftCommand: 'redshift'" \
                 "redshiftCommand: '${redshift}/bin/redshift'" \
       --replace "redshiftOneTimeCommand: 'redshift -O " \
-                "redshiftOneTimeCommand: '${redshift}/bin/redshift -O "
+                "redshiftOneTimeCommand: '${redshift}/bin/redshift -P -O " \
+      --replace "redshift -x" \
+                "${redshift}/bin/redshift -x"
 
     substituteInPlace package/contents/ui/config/ConfigAdvanced.qml \
       --replace "'redshift -V'" \
