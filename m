From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 0.8.4 -> 2.0.0-rc1
Date: Mon, 31 Aug 2020 17:26:33 +0000
Message-ID: <96432.c683918784@nixpkgs.nixlore.dev>
In-Reply-To: <96432@nixpkgs.nixlore.dev>
References: <96432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96432#issuecomment-683918784
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also using a modified version of your overlay, @hmenke:
```nix
# From: [u/_hmenke](https://www.reddit.com/user/_hmenke/)
# Answer: https://www.reddit.com/r/NixOS/comments/ihc2se/help_in_packaging_the_latest_zfs_release/g2zifld?utm_source=share&utm_medium=web2x&context=3

self: super: 
let
  patches = [];
  version = "2.0.0-rc1";
  src = self.fetchFromGitHub {
    owner = "openzfs";
    repo = "zfs";
    rev = "zfs-${version}";
    sha256 = "0d1m5zwgqzfwbscvb60zvzkjgl5nkbvas22vjsyci3xygz0qwjsb";
  };
in
{
  linuxPackages_latest = super.linuxPackages_latest.extend (linuxPackagesSelf: linuxPackagesSuper: {
    zfsUnstable = linuxPackagesSuper.zfsUnstable.overrideAttrs (oldAttrs: rec {
      inherit patches version src;
      name = "zfs-kernel-${version}-${linuxPackagesSuper.kernel.version}";
      postPatch = (builtins.replaceStrings [ "./module/zfs/zfs_ctldir.c" ] [ "./module/os/linux/zfs/zfs_ctldir.c" ] oldAttrs.postPatch);
    });
  });

  linuxPackages_latest_xen_dom0 = super.linuxPackages_latest_xen_dom0.extend (linuxPackagesSelf: linuxPackagesSuper: {
    zfsUnstable = linuxPackagesSuper.zfsUnstable.overrideAttrs (oldAttrs: rec {
      inherit patches version src;
      name = "zfs-kernel-${version}-${linuxPackagesSuper.kernel.version}";
      postPatch = (builtins.replaceStrings [ "./module/zfs/zfs_ctldir.c" ] [ "./module/os/linux/zfs/zfs_ctldir.c" ] oldAttrs.postPatch);
    });
  });

  linuxPackages_zen = super.linuxPackages_zen.extend (linuxPackagesSelf: linuxPackagesSuper: {
    zfsUnstable = linuxPackagesSuper.zfsUnstable.overrideAttrs (oldAttrs: rec {
      inherit patches version src;
      name = "zfs-kernel-${version}-${linuxPackagesSuper.kernel.version}";
      postPatch = (builtins.replaceStrings [ "./module/zfs/zfs_ctldir.c" ] [ "./module/os/linux/zfs/zfs_ctldir.c" ] oldAttrs.postPatch);
    });
  });

  zfsUnstable = super.zfsUnstable.overrideAttrs(oldAttrs: rec {
    inherit patches version src;
    name = "zfs-user-${version}";
    postPatch = (builtins.replaceStrings [ "./lib/libshare/nfs.c" ] [ "./lib/libshare/os/linux/nfs.c" ] oldAttrs.postPatch) + ''
      substituteInPlace ./config/zfs-build.m4 --replace "/etc/default" "$out/etc/default"
      substituteInPlace ./contrib/initramfs/conf.d/Makefile.am \
        --replace "/usr/share/initramfs-tools/conf.d" "$out/usr/share/initramfs-tools/conf.d"
      substituteInPlace ./contrib/initramfs/conf-hooks.d/Makefile.am \
        --replace "/usr/share/initramfs-tools/conf-hooks.d" "$out/usr/share/initramfs-tools/conf-hooks.d"
    '';
  });
}
```
