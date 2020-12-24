From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS broke for most programs after recent update on the nixos-unstable channel
Date: Thu, 24 Dec 2020 23:14:44 +0000
Message-ID: <107537.c751128737@nixpkgs.nixlore.dev>
In-Reply-To: <107537@nixpkgs.nixlore.dev>
References: <107537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107537#issuecomment-751128737
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I figured out what's the problem here. I opened an upstream issue: https://github.com/systemd/systemd/issues/18078

Can you try if the following patch works around the issue?
```
From 7e5a4e90f8e3048fa2c054b4451e89e296030053 Mon Sep 17 00:00:00 2001
From: Florian Klink <flokli@flokli.de>
Date: Fri, 25 Dec 2020 00:13:53 +0100
Subject: [PATCH] nixos/systemd: provide libidn2 for systemd-resolved

---
 nixos/modules/system/boot/resolved.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 84bc9b78076..7fe8f4dfb7e 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -1,4 +1,4 @@
-{ config, lib, ... }:
+{ config, pkgs, lib, ... }:
 
 with lib;
 let
@@ -150,6 +150,9 @@ in
       wantedBy = [ "multi-user.target" ];
       aliases = [ "dbus-org.freedesktop.resolve1.service" ];
       restartTriggers = [ config.environment.etc."systemd/resolved.conf".source ];
+      # Upstream bug: https://github.com/systemd/systemd/issues/18078
+      # systemd-resolved without libidn2 is broken
+      environment.LD_LIBRARY_PATH = "${lib.getLib pkgs.libidn2}/lib";
     };
 
     environment.etc = {
-- 
2.29.2

```
