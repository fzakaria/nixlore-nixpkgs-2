From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 05 Jun 2021 17:02:32 +0000
Message-ID: <113244.c855267155@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#issuecomment-855267155
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should make it easier to get started:
```diff
diff --git a/nixos/modules/services/misc/sourcehut/sourcehut.xml b/nixos/modules/services/misc/sourcehut/sourcehut.xml
index bfe89e9e2f6..17f52204414 100644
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
+        webhooks.private-key = "SECRET";
     };
   };

diff --git a/pkgs/applications/version-management/sourcehut/default.nix b/pkgs/applications/version-management/sourcehut/default.nix
index 43d783e1934..efbaa1bcc9f 100644
--- a/pkgs/applications/version-management/sourcehut/default.nix
+++ b/pkgs/applications/version-management/sourcehut/default.nix
@@ -32,6 +32,7 @@ in
 with python.pkgs; recurseIntoAttrs {
   inherit python;
   buildsrht = toPythonApplication buildsrht;
+  coresrht = toPythonApplication srht;
   dispatchsrht = toPythonApplication dispatchsrht;
   gitsrht = toPythonApplication gitsrht;
   hgsrht = toPythonApplication hgsrht;
```
This makes the `coresrht` package containing `srht-keygen` available at the top level and updates the documentation. I've moved a few options around to make it like my configuration, which works flawlessly.
