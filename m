From: =?utf-8?q?F=C3=A9lix_Baylac-Jacqu=C3=A9?= <felix@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nsd: atomically create state directories with appropriate mode
Date: Sat, 01 May 2021 19:48:28 +0000
Message-ID: <121427.patch.2becf5e47c08@nixpkgs.nixlore.dev>
In-Reply-To: <121427@nixpkgs.nixlore.dev>
References: <121427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121427/commits/2becf5e47c082603da0319321723c4f14cb282cb
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to https://github.com/NixOS/nixpkgs/issues/121293

I'm not 100% sure this is an actual vulnerability, the statedir being
700, I'm not really sure we could exploit this to extract secrets.

Better be safe than sorry though.

Replacing the file creation followed by chmod/chown with atomic
install statements.
---
 nixos/modules/services/networking/nsd.nix | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/networking/nsd.nix b/nixos/modules/services/networking/nsd.nix
index f33c350a257a..fda5b2a5d547 100644
--- a/nixos/modules/services/networking/nsd.nix
+++ b/nixos/modules/services/networking/nsd.nix
@@ -136,9 +136,9 @@ let
   copyKeys = concatStrings (mapAttrsToList (keyName: keyOptions: ''
     secret=$(cat "${keyOptions.keyFile}")
     dest="${stateDir}/private/${keyName}"
-    echo "  secret: \"$secret\"" > "$dest"
-    chown ${username}:${username} "$dest"
-    chmod 0400 "$dest"
+    tempsec="$(mktemp)"
+    echo "  secret: \"$secret\"" > "$tempsec"
+    install -m 0400 -o ${username} -g ${username} "$tempsec" -D "$dest"
   '') cfg.keys);
 
 
@@ -438,9 +438,7 @@ let
   dnssecTools = pkgs.bind.override { enablePython = true; };
 
   signZones = optionalString dnssec ''
-    mkdir -p ${stateDir}/dnssec
-    chown ${username}:${username} ${stateDir}/dnssec
-    chmod 0600 ${stateDir}/dnssec
+    install -dm 0600 -u ${username} -g ${username} ${stateDir}/dnssec
 
     ${concatStrings (mapAttrsToList signZone dnssecZones)}
   '';
@@ -930,9 +928,9 @@ in
         rm -Rf "${stateDir}/private/"
         rm -Rf "${stateDir}/tmp/"
 
-        mkdir -m 0700 -p "${stateDir}/private"
-        mkdir -m 0700 -p "${stateDir}/tmp"
-        mkdir -m 0700 -p "${stateDir}/var"
+        install -dm 0700 -o ${username} -g ${username} ${stateDir}/private
+        install -dm 0700 -o ${username} -g ${username} ${stateDir}/tmp
+        install -dm 0700 -o ${username} -g ${username} ${stateDir}/var
 
         cat > "${stateDir}/don't touch anything in here" << EOF
         Everything in this directory except NSD's state in var and dnssec
@@ -940,14 +938,12 @@ in
         the nsd.service pre-start script.
         EOF
 
-        chown ${username}:${username} -R "${stateDir}/private"
-        chown ${username}:${username} -R "${stateDir}/tmp"
-        chown ${username}:${username} -R "${stateDir}/var"
-
         rm -rf "${stateDir}/zones"
         cp -rL "${nsdEnv}/zones" "${stateDir}/zones"
 
         ${copyKeys}
+
+        chown ${username}:${username} -R "${stateDir}/var"
       '';
     };
 
