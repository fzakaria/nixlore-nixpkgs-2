From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssmtp: adding debug option
Date: Sat, 06 Jun 2020 04:32:41 +0000
Message-ID: <89594.patch.6703edbbc701@nixpkgs.nixlore.dev>
In-Reply-To: <89594@nixpkgs.nixlore.dev>
References: <89594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89594/commits/6703edbbc701c163e8d16918336f4a6f2f7351de
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ssmtp.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/ssmtp.nix b/nixos/modules/programs/ssmtp.nix
index c7a947393496..868eb843871a 100644
--- a/nixos/modules/programs/ssmtp.nix
+++ b/nixos/modules/programs/ssmtp.nix
@@ -24,6 +24,7 @@ in
     (mkRenamedOptionModule [ "networking" "defaultMailServer" "authPass" ] [ "services" "ssmtp" "authPass" ])
     (mkRenamedOptionModule [ "networking" "defaultMailServer" "authPassFile" ] [ "services" "ssmtp" "authPassFile" ])
     (mkRenamedOptionModule [ "networking" "defaultMailServer" "setSendmail" ] [ "services" "ssmtp" "setSendmail" ])
+    (mkRenamedOptionModule [ "networking" "defaultMailServer" "debug£" ] [ "services" "ssmtp" "debug" ])
   ];
 
   options = {
@@ -135,6 +136,12 @@ in
         description = "Whether to set the system sendmail to ssmtp's.";
       };
 
+      debug = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Log the entire contents of emails sent via sSMTP, including headers, to syslog.";
+      };
+
     };
 
   };
@@ -157,7 +164,7 @@ in
         ${optionalString (cfg.domain != "") "rewriteDomain=${cfg.domain}"}
         UseTLS=${yesNo cfg.useTLS}
         UseSTARTTLS=${yesNo cfg.useSTARTTLS}
-        #Debug=YES
+        Debug=${yesNo cfg.debug}
         ${optionalString (cfg.authUser != "")       "AuthUser=${cfg.authUser}"}
         ${optionalString (cfg.authPassFile != null) "AuthPassFile=${cfg.authPassFile}"}
       '';
