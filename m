From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gammastep: 2.0.1 -> 2.0.2
Date: Sun, 06 Sep 2020 14:13:11 +0000
Message-ID: <97290.patch.484ecd7a8c84@nixpkgs.nixlore.dev>
In-Reply-To: <97290@nixpkgs.nixlore.dev>
References: <97290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97290/commits/484ecd7a8c84269a408e40348f1b17a9f616ecce
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/redshift/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index a95e5226f9bd..86c787df62aa 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -24,11 +24,6 @@ let
         ./575.patch
       ];
 
-      postPatch = stdenv.lib.optionalString (pname == "gammastep") ''
-        substituteInPlace configure.ac \
-          --replace "[gammastep], [2.0]" "[gammastep], [${version}]"
-      '';
-
       nativeBuildInputs = [
         autoconf
         automake
@@ -132,13 +127,13 @@ rec {
 
   gammastep = mkRedshift rec {
     pname = "gammastep";
-    version = "2.0.1";
+    version = "2.0.2";
 
     src = fetchFromGitLab {
       owner = "chinstrap";
       repo = pname;
       rev = "v${version}";
-      sha256 = "1ky4h892sg2mfbwwq5xv0vnjflsl2x3nsy5q456r1kyk1gwkj0rg";
+      sha256 = "09wqlz3yya955galhs20014qfwm2yk0lxhyqdsw8gwddvcpyprzg";
     };
 
     meta = redshift.meta // {
