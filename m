From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vsftpd: allocate group; fix fallout of #133166
Date: Tue, 14 Sep 2021 18:23:44 +0000
Message-ID: <137854.c919405590@nixpkgs.nixlore.dev>
In-Reply-To: <137854@nixpkgs.nixlore.dev>
References: <137854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137854#issuecomment-919405590
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working variant:
```diff
diff --git a/nixos/modules/services/networking/vsftpd.nix b/nixos/modules/services/networking/vsftpd.nix
index c57994533c1..072bd3223d1 100644
--- a/nixos/modules/services/networking/vsftpd.nix
+++ b/nixos/modules/services/networking/vsftpd.nix
@@ -282,7 +282,8 @@ in

     users.users = {
       "vsftpd" = {
-        uid = config.ids.uids.vsftpd;
+        isSystemUser = true;
+        group = "vsftpd";
         description = "VSFTPD user";
         home = if cfg.localRoot != null
                then cfg.localRoot # <= Necessary for virtual users.
@@ -297,6 +298,7 @@ in
         };
     };

+    users.groups.vsftpd = {};
     users.groups.ftp.gid = config.ids.gids.ftp;

     # If you really have to access root via FTP use mkOverride or userlistDeny

```
