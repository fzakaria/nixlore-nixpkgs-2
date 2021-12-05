From: "Sean Heath" <6528011+seandheath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update permissions for ddclient.conf file
Date: Sun, 05 Dec 2021 08:38:16 +0000
Message-ID: <148679.patch.91baff89c544@nixpkgs.nixlore.dev>
In-Reply-To: <148679@nixpkgs.nixlore.dev>
References: <148679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148679/commits/91baff89c544e1b935fb12a8bc90271cd81e0017
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running ddclient with the current configuration we receive this warning:
```
WARNING:  file /run/ddclient/ddclient.conf: file /run/ddclient/ddclient.conf must be accessible only by its owner.
```

This change should adjust the permissions for the ddclient.conf file to be -r-------- (read only by owner)

(cherry picked from commit f5582528aaa639d4835fb09869ea8e590d8acaee)
---
 nixos/modules/services/networking/ddclient.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
index fd9c216b0602..2e3ca3532397 100644
--- a/nixos/modules/services/networking/ddclient.nix
+++ b/nixos/modules/services/networking/ddclient.nix
@@ -29,7 +29,7 @@ let
   configFile = if (cfg.configFile != null) then cfg.configFile else configFile';
 
   preStart = ''
-    install ${configFile} /run/${RuntimeDirectory}/ddclient.conf
+    install --mode=0400 ${configFile} /run/${RuntimeDirectory}/ddclient.conf
     ${lib.optionalString (cfg.configFile == null) (if (cfg.passwordFile != null) then ''
       password=$(head -n 1 ${cfg.passwordFile})
       sed -i "s/^password=$/password=$password/" /run/${RuntimeDirectory}/ddclient.conf
