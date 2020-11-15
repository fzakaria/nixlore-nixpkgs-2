From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea: preStart fails when there are users with a space in their username
Date: Sun, 15 Nov 2020 11:30:58 +0000
Message-ID: <103831.c727555150@nixpkgs.nixlore.dev>
In-Reply-To: <103831@nixpkgs.nixlore.dev>
References: <103831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103831#issuecomment-727555150
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this might do the trick (untested):

```patch
diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index af80e99746b..bb306ae1ae1 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -462,19 +462,19 @@ in
       in ''
         # copy custom configuration and generate a random secret key if needed
         ${optionalString (cfg.useWizard == false) ''
-          cp -f ${configFile} ${runConfig}
+          cp -f ${configFile} "${runConfig}"
 
-          if [ ! -e ${secretKey} ]; then
-              ${gitea}/bin/gitea generate secret SECRET_KEY > ${secretKey}
+          if [ ! -e "${secretKey}" ]; then
+              ${gitea}/bin/gitea generate secret SECRET_KEY > "${secretKey}"
           fi
 
-          if [ ! -e ${jwtSecret} ]; then
-              ${gitea}/bin/gitea generate secret LFS_JWT_SECRET > ${jwtSecret}
+          if [ ! -e "${jwtSecret}" ]; then
+              ${gitea}/bin/gitea generate secret LFS_JWT_SECRET > "${jwtSecret}"
           fi
 
-          KEY="$(head -n1 ${secretKey})"
+          KEY=$(head -n1 "${secretKey}")
           DBPASS="$(head -n1 ${cfg.database.passwordFile})"
-          JWTSECRET="$(head -n1 ${jwtSecret})"
+          JWTSECRET=$(head -n1 "${jwtSecret}")
           ${if (cfg.mailerPasswordFile == null) then ''
             MAILERPASSWORD="#mailerpass#"
           '' else ''
@@ -484,8 +484,8 @@ in
               -e "s,#dbpass#,$DBPASS,g" \
               -e "s,#jwtsecret#,$JWTSECRET,g" \
               -e "s,#mailerpass#,$MAILERPASSWORD,g" \
-              -i ${runConfig}
-          chmod 640 ${runConfig} ${secretKey} ${jwtSecret}
+              -i "${runConfig}"
+          chmod 640 "${runConfig}" "${secretKey}" "${jwtSecret}"
         ''}
 
         # update all hooks' binary paths
@@ -499,9 +499,9 @@ in
         fi
 
         # update command option in authorized_keys
-        if [ -r ${cfg.stateDir}/.ssh/authorized_keys ]
+        if [ -r "${cfg.stateDir}/.ssh/authorized_keys" ]
         then
-          sed -ri 's,/nix/store/[a-z0-9.-]+/bin/gitea,${gitea}/bin/gitea,g' ${cfg.stateDir}/.ssh/authorized_keys
+          sed -ri 's,/nix/store/[a-z0-9.-]+/bin/gitea,${gitea}/bin/gitea,g' "${cfg.stateDir}/.ssh/authorized_keys"
         fi
       '';
```
