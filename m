From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libvirt: 7.10.0 -> 8.1.0
Date: Tue, 15 Mar 2022 11:40:36 +0000
Message-ID: <164140.c1067890564@nixpkgs.nixlore.dev>
In-Reply-To: <164140@nixpkgs.nixlore.dev>
References: <164140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164140#issuecomment-1067890564
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error start default network with use hardening mode:
```
virsh net-list --all
 Name      State      Autostart   Persistent
----------------------------------------------
 default   inactive   yes         yes

```
The error occurs because service `disable-kernel-module-loading` service starts before service `libvirtd` service.
Fix variant:
```
diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index ab87394a30e..97b85751a99 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -322,6 +322,7 @@ in
       requires = [ "libvirtd-config.service" ];
       after = [ "libvirtd-config.service" ]
         ++ optional vswitch.enable "ovs-vswitchd.service";
+      wantedBy = [ "multi-user.target" ];

       environment.LIBVIRTD_ARGS = escapeShellArgs (
         [
```

Or is there another variant?
cc @lovesegfault @rnhmjoj
