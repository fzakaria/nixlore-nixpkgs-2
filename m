From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.syncthing-many-devices: init
Date: Fri, 13 Oct 2023 07:15:10 +0000
Message-ID: <260306.c1761023698@nixpkgs.nixlore.dev>
In-Reply-To: <260306@nixpkgs.nixlore.dev>
References: <260306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260306#issuecomment-1761023698
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry @3JlOy-PYCCKUi but it didn't reproduce to me. For reference, I applied the following revert+your patch on top of this PR:

patch
```diff
diff --git i/nixos/modules/services/networking/syncthing.nix w/nixos/modules/services/networking/syncthing.nix
index c821fbd4eb8e..d3f6853424c8 100644
--- i/nixos/modules/services/networking/syncthing.nix
+++ w/nixos/modules/services/networking/syncthing.nix
@@ -36,16 +36,17 @@ let
     # be careful not to leak secrets in the filesystem or in process listings
     umask 0077
 
+    # get the api key by parsing the config.xml
+    while
+        ! ${pkgs.libxml2}/bin/xmllint \
+            --xpath 'string(configuration/gui/apikey)' \
+            ${cfg.configDir}/config.xml \
+            >"$RUNTIME_DIRECTORY/api_key"
+    do sleep 1; done
+
+    (printf "X-API-Key: "; cat "$RUNTIME_DIRECTORY/api_key") >"$RUNTIME_DIRECTORY/headers"
+
     curl() {
-        # get the api key by parsing the config.xml
-        while
-            ! ${pkgs.libxml2}/bin/xmllint \
-                --xpath 'string(configuration/gui/apikey)' \
-                ${cfg.configDir}/config.xml \
-                >"$RUNTIME_DIRECTORY/api_key"
-        do sleep 1; done
-
-        (printf "X-API-Key: "; cat "$RUNTIME_DIRECTORY/api_key") >"$RUNTIME_DIRECTORY/headers"
         ${pkgs.curl}/bin/curl -sSLk -H "@$RUNTIME_DIRECTORY/headers" \
             --retry 1000 --retry-delay 1 --retry-all-errors \
             "$@"
diff --git i/nixos/tests/syncthing-many-devices.nix w/nixos/tests/syncthing-many-devices.nix
index 7cc627298cf4..51db9d416e55 100644
--- i/nixos/tests/syncthing-many-devices.nix
+++ w/nixos/tests/syncthing-many-devices.nix
@@ -86,6 +86,11 @@ in {
           devices
           folders
         ;
+        options = {
+          autoUpgradeIntervalH = 0;
+          urAccepted = -1;
+        };
+        gui.theme = "dark";
       };
     };
   };
```
I also read the documentation for the options you mentioned, and I can't imagine how that would have anything to do with the API's performance, and whether the API key changes during run...

BTW for easier communication, you can use this button:

![image](https://github.com/NixOS/nixpkgs/assets/10998835/8f83250e-4712-4c1a-ad9c-91e4af6e81e5)

To attach patches in code blocks. The website you use forces me to download the patches.
