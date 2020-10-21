From: "Karl" <37496339+aquarial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] redshift-plasma-applet: note upstream fix
Date: Wed, 21 Oct 2020 20:12:49 +0000
Message-ID: <101279.patch.b03fa062123c@nixpkgs.nixlore.dev>
In-Reply-To: <101279@nixpkgs.nixlore.dev>
References: <101279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101279/commits/b03fa062123c85af6db15d17c2102f2b6e23a2b9
X-GitHub-Login: aquarial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/redshift-plasma-applet/default.nix            | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/redshift-plasma-applet/default.nix b/pkgs/applications/misc/redshift-plasma-applet/default.nix
index 25da257d9cf9..8639d857dd95 100644
--- a/pkgs/applications/misc/redshift-plasma-applet/default.nix
+++ b/pkgs/applications/misc/redshift-plasma-applet/default.nix
@@ -6,6 +6,8 @@ stdenv.mkDerivation {
   pname = "redshift-plasma-applet";
   inherit version;
 
+  # most recent source is https://invent.kde.org/plasma/plasma-redshift-control
+  # but it breaks toggling off.
   src = fetchFromGitHub {
     owner = "kotelnik";
     repo = "plasma-applet-redshift-control";
@@ -17,11 +19,15 @@ stdenv.mkDerivation {
     substituteInPlace package/contents/ui/main.qml \
       --replace "redshiftCommand: 'redshift'" \
                 "redshiftCommand: '${redshift}/bin/redshift'" \
-      --replace "redshiftOneTimeCommand: 'redshift -O " \
-                "redshiftOneTimeCommand: '${redshift}/bin/redshift -P -O " \
       --replace "redshift -x" \
                 "${redshift}/bin/redshift -x"
 
+    # change this line when src is updated
+    # upstream adds -P option, but breaks toggling the applet off
+    substituteInPlace package/contents/ui/main.qml \
+      --replace "redshiftOneTimeCommand: 'redshift -O " \
+                "redshiftOneTimeCommand: '${redshift}/bin/redshift -P -O "
+
     substituteInPlace package/contents/ui/config/ConfigAdvanced.qml \
       --replace "'redshift -V'" \
                 "'${redshift}/bin/redshift -V'"
