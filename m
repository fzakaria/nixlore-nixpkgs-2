From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] nixos/openldap: Add delcarativeConfig by suffix
Date: Mon, 03 Aug 2020 14:28:32 +0000
Message-ID: <94610.patch.057cb570beb9@nixpkgs.nixlore.dev>
In-Reply-To: <94610@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610/commits/057cb570beb9226b610dffa00cffd98b007a0686
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding by index could be an issue if the user wanted the data to be
added to a DB other than the first.
---
 nixos/modules/services/databases/openldap.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
index afe24597e03f..d03c8cd7cfd3 100644
--- a/nixos/modules/services/databases/openldap.nix
+++ b/nixos/modules/services/databases/openldap.nix
@@ -474,14 +474,14 @@ in {
             ${openldap}/bin/slaptest -f ${configFile} -F ${configDir} || true
           '' else ''
             rm -Rf '${configDir}'/*
-            ${openldap}/bin/slapadd -F ${configDir} -n0 -l ${settingsFile}
+            ${openldap}/bin/slapadd -F ${configDir} -bcn=config -l ${settingsFile}
           ''
         )}
         chown -R "${cfg.user}:${cfg.group}" '${configDir}'
 
         ${optionalString (cfg.declarativeContents != null) ''
           rm -Rf '${lib.head dataDirs}'/*
-          ${openldap}/bin/slapadd -F ${configDir} -n1 -l ${dataFile}
+          ${openldap}/bin/slapadd -F ${configDir} -b${cfg.suffix} -l ${dataFile}
           chown -R "${cfg.user}:${cfg.group}" ${lib.escapeShellArgs dataDirs}
         ''}
 
