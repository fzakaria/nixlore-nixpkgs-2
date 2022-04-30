From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: reduce closure size
Date: Sat, 30 Apr 2022 19:41:46 +0000
Message-ID: <170460.rc862389938@nixpkgs.nixlore.dev>
In-Reply-To: <170460.rc859713666@nixpkgs.nixlore.dev>
References: <170460@nixpkgs.nixlore.dev> <170460.rc859713666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170460#discussion_r862389938
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -68,7 +68,7 @@ let
>            # And if it's enabled by default, only change that if we explicitly disable python to remove python from the closure
>            nfs-utils.override (old: { enablePython = old.enablePython or true && enablePython; })
>          }/bin/exportfs"
> -        substituteInPlace ./lib/libshare/smb.h        --replace "/usr/bin/net"            "${samba}/bin/net"
> +        substituteInPlace ./lib/libshare/smb.h        --replace "/usr/bin/net"            "/run/current-system/sw/bin/net"

If complete this variant? I don't know how to read variable.
```diff
diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index 992f948e8cd..873793b2074 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -244,6 +244,7 @@ in

         security.pam.services.samba = {};
         environment.systemPackages = [ cfg.package ];
+        environment.variables = { LOCATE_SAMBA_NET = "${cfg.package}/bin/net"; };

         networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ 139 445 ];
         networking.firewall.allowedUDPPorts = mkIf cfg.openFirewall [ 137 138 ];
diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 5a5fd2d19a8..9025ba942ca 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -68,7 +68,7 @@ let
           # And if it's enabled by default, only change that if we explicitly disable python to remove python from the closure
           nfs-utils.override (old: { enablePython = old.enablePython or true && enablePython; })
         }/bin/exportfs"
-        substituteInPlace ./lib/libshare/smb.h        --replace "/usr/bin/net"            "${samba}/bin/net"
+        substituteInPlace ./lib/libshare/smb.h        --replace '"/usr/bin/net"'          'getenv("LOCATE_SAMBA_NET")'
         substituteInPlace ./config/user-systemd.m4    --replace "/usr/lib/modules-load.d" "$out/etc/modules-load.d"
         substituteInPlace ./config/zfs-build.m4       --replace "\$sysconfdir/init.d"     "$out/etc/init.d" \
                                                       --replace "/etc/default"            "$out/etc/default"

```
