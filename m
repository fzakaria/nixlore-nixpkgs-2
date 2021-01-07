From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/redshift: allow setting gamma.{day,night} as a string
Date: Thu, 07 Jan 2021 00:10:40 +0000
Message-ID: <108625.patch.36156bab1230@nixpkgs.nixlore.dev>
In-Reply-To: <108625@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625/commits/36156bab123083ca422bc3f00e70ca4e00276df2
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Redshift support setting each color channel individually in the
following format: "0.8:07:0.8". So support this case too.

Also, improve type checking in `extraConfig`.
---
 nixos/modules/services/x11/redshift.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
index ddb2f84837af..52e7de6ec0e3 100644
--- a/nixos/modules/services/x11/redshift.nix
+++ b/nixos/modules/services/x11/redshift.nix
@@ -78,19 +78,25 @@ in {
 
     gamma = {
       day = mkOption {
-        type = types.float;
+        type = with types; either float str;
         default = 1.0;
         description = ''
           Screen gamma to apply during the day,
           between <literal>0.1</literal> and <literal>1.0</literal>.
+
+          It is also possible to set screen gamma for each color channel
+          individually, using <literal>"0.8:0.7:0.8"</literal>.
         '';
       };
       night = mkOption {
-        type = types.float;
+        type = with types; either float str;
         default = 1.0;
         description = ''
           Screen gamma to apply during the night,
           between <literal>0.1</literal> and <literal>1.0</literal>.
+
+          It is also possible to set screen gamma for each color channel
+          individually, using <literal>"0.8:0.7:0.8"</literal>.
         '';
       };
     };
@@ -122,7 +128,7 @@ in {
     };
 
     extraConfig = mkOption {
-      type = types.attrs;
+      type = with types; attrsOf (attrsOf (oneOf [float int str]));
       default = {};
       example = {
         redshift = {
