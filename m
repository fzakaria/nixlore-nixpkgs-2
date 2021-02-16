From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] nixos/sourcehut: update docs
Date: Tue, 16 Feb 2021 00:38:42 +0000
Message-ID: <113244.patch.6c4a9c6c6eec@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244/commits/6c4a9c6c6eecd588ad936986b1c102b90aa2a79e
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/misc/sourcehut/default.nix        |  3 ++-
 .../services/misc/sourcehut/sourcehut.xml      | 18 ++++++++++--------
 .../version-management/sourcehut/default.nix   |  1 +
 3 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
index 235d01bcd15a..9c812d6b043c 100644
--- a/nixos/modules/services/misc/sourcehut/default.nix
+++ b/nixos/modules/services/misc/sourcehut/default.nix
@@ -10,6 +10,7 @@ let
   python = pkgs.sourcehut.python.withPackages (ps: with ps; [
     gunicorn
     # Sourcehut services
+    srht
     buildsrht
     dispatchsrht
     gitsrht
@@ -137,7 +138,7 @@ in
         )
         cfg.settings);
 
-    environment.systemPackages = with pkgs.sourcehut.python.pkgs; map toPythonApplication [ srht ];
+    environment.systemPackages = [ pkgs.sourcehut.coresrht ];
 
     # PostgreSQL server
     services.postgresql.enable = mkOverride 999 true;
diff --git a/nixos/modules/services/misc/sourcehut/sourcehut.xml b/nixos/modules/services/misc/sourcehut/sourcehut.xml
index bfe89e9e2f69..ab9a8c6cb4be 100644
--- a/nixos/modules/services/misc/sourcehut/sourcehut.xml
+++ b/nixos/modules/services/misc/sourcehut/sourcehut.xml
@@ -42,16 +42,18 @@ in {
 
   services.sourcehut = {
     <link linkend="opt-services.sourcehut.enable">enable</link> = true;
-    <link linkend="opt-services.sourcehut.originBase">originBase</link> = "${fqdn}";
+    <link linkend="opt-services.sourcehut.originBase">originBase</link> = fqdn;
     <link linkend="opt-services.sourcehut.services">services</link> = [ "meta" "man" "git" ];
     <link linkend="opt-services.sourcehut.settings">settings</link> = {
-        "sr.ht".environment = "production";
-        global-domain = "${fqdn}";
-        origin = "https://${fqdn}";
-        # Produce keys with srht-keygen.
-        network-key = "SECRET";
-        service-key = "SECRET";
-        private-key= "SECRET";
+        "sr.ht" = {
+          environment = "production";
+          global-domain = fqdn;
+          origin = "https://${fqdn}";
+          # Produce keys with srht-keygen from <package>sourcehut.coresrht</package>.
+          network-key = "SECRET";
+          service-key = "SECRET";
+        };
+        webhooks.private-key= "SECRET";
     };
   };
 
diff --git a/pkgs/applications/version-management/sourcehut/default.nix b/pkgs/applications/version-management/sourcehut/default.nix
index 43d783e1934d..401a1437b7d9 100644
--- a/pkgs/applications/version-management/sourcehut/default.nix
+++ b/pkgs/applications/version-management/sourcehut/default.nix
@@ -31,6 +31,7 @@ let
 in
 with python.pkgs; recurseIntoAttrs {
   inherit python;
+  coresrht = toPythonApplication srht;
   buildsrht = toPythonApplication buildsrht;
   dispatchsrht = toPythonApplication dispatchsrht;
   gitsrht = toPythonApplication gitsrht;
