From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Thu, 24 Mar 2022 18:25:03 +0000
Message-ID: <164943.rc834605854@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc834591738@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc834591738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r834605854
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,376 @@
> [...]
> +      objects = [
> +        { object = "${cfg.package}/lib/systemd/systemd"; symlink = "/init"; }
> +        { object = stage1Units; symlink = "/etc/systemd/system"; }
> +
> +        # TODO: Limit this to the bare necessities
> +        { object = "${cfg.package}/lib"; }
> +
> +        { object = "${cfg.package.util-linux}/bin/mount"; }

switching from `util-linux` to busybox actually increases size:
```
diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 0e73e02066d..e3239f03665 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -305,9 +305,9 @@ in {
         # TODO: Limit this to the bare necessities
         { object = "${cfg.package}/lib"; }
 
-        { object = "${cfg.package.util-linux}/bin/mount"; }
-        { object = "${cfg.package.util-linux}/bin/umount"; }
-        { object = "${cfg.package.util-linux}/bin/sulogin"; }
+        { object = "${pkgs.busybox}/bin/mount"; }
+        { object = "${pkgs.busybox}/bin/umount"; }
+        { object = "${pkgs.busybox}/bin/sulogin"; }
 
         {
           object = builtins.toFile "system.conf" ''
```

Total initrd will be 12M (vs 9.9M before)
