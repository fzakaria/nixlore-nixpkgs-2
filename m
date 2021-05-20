From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Phosh does not start g-s-d
Date: Thu, 20 May 2021 06:01:47 +0000
Message-ID: <123735.c844726397@nixpkgs.nixlore.dev>
In-Reply-To: <123735@nixpkgs.nixlore.dev>
References: <123735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123735#issuecomment-844726397
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, some progress:

https://source.puri.sm/Librem5/phosh/-/blob/b2e68d269bb58f53e3b3bb690abe3b803a6c9535/data/phosh.in#L10-14

```diff
--- a/pkgs/applications/window-managers/phosh/default.nix
+++ b/pkgs/applications/window-managers/phosh/default.nix
@@ -38,7 +38,7 @@ let
 
   executable = writeText "phosh" ''
     PHOC_INI=@out@/share/phosh/phoc.ini
-    GNOME_SESSION_ARGS="--disable-acceleration-check --session=phosh --debug"
+    GNOME_SESSION_ARGS="--disable-acceleration-check --session=phosh --debug --builtin"
 
     if [ -f /etc/phosh/phoc.ini ]; then
       PHOC_INI=/etc/phosh/phoc.ini
```

I feel this is not a solution, but a workaround. It does make keyboard shortcuts work, and brightness work. I have to check more in depth for other things. When ran under gdm (unverified as a service) it also fixes the hardware power/volume buttons being usable. Though oddly it doesn't seem to help with the night light feature. (Looking into another issue.)

Could it be that we need to pass something to `gnome-session` for it to properly manage with systemd?
