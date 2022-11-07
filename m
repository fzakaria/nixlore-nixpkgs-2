From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: don't start Plymouth on config switch
Date: Mon, 07 Nov 2022 11:17:13 +0000
Message-ID: <199784.c1305458607@nixpkgs.nixlore.dev>
In-Reply-To: <199784@nixpkgs.nixlore.dev>
References: <199784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199784#issuecomment-1305458607
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this something that only happens on nixos-unstable?

On nixos-22.05, I enabled plymouth, rebooted (and saw new splash screen on boot), then applied this diff:

```patch
diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index 59037d4e6b4..69c57a22e4b 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -214,6 +214,7 @@ in
         plymouth-read-write.wantedBy = [ "sysinit.target" ];
         plymouth-reboot.wantedBy = [ "reboot.target" ];
         plymouth-start.wantedBy = [ "initrd-switch-root.target" "sysinit.target" ];
+        plymouth-start.description = "@bjornfor was here";
         plymouth-switch-root-initramfs.wantedBy = [ "halt.target" "kexec.target" "plymouth-switch-root-initramfs.service" "poweroff.target" "reboot.target" ];
         plymouth-switch-root.wantedBy = [ "initrd-switch-root.target" ];
       };
```

and ran `nixos-rebuild switch`. But `plymouth-start.service` didn't get restarted. In fact, it doesn't seem to have been enabled at all, even during boot.

This seems to be the only plymouth services ran during boot for me:

```
$ systemd-analyze blame | grep plymouth
2.492s plymouth-quit-wait.service
  12ms plymouth-read-write.service
```
