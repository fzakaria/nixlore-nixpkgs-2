From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] firefox: prefer ExtensionSettings.install_url
Date: Fri, 09 Jun 2023 22:05:30 +0000
Message-ID: <236933.patch.94c3ee44f8e6@nixpkgs.nixlore.dev>
In-Reply-To: <236933@nixpkgs.nixlore.dev>
References: <236933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236933/commits/94c3ee44f8e66a760dfb863a4c71f14b31415917
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is recommended over `Extensions`. See
https://github.com/mozilla/policy-templates/blob/v4.12/docs/index.md#extensions
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 6b08a891ec69..b9526fa4e737 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -133,15 +133,10 @@ let
             ret // {
               "${e.extid}" = {
                 installation_mode = "allowed";
+                install_url = "file://${e.outPath}/${e.extid}.xpi";
               };
             }
           ) {} extensions;
-
-          Extensions = {
-            Install = lib.foldr (e: ret:
-              ret ++ [ "${e.outPath}/${e.extid}.xpi" ]
-            ) [] extensions;
-          };
         } // lib.optionalAttrs smartcardSupport {
           SecurityDevices = {
             "OpenSC PKCS#11 Module" = "opensc-pkcs11.so";
