From: "putchar" <putchar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swtpm not in PATH for libvirtd
Date: Wed, 20 Oct 2021 09:08:58 +0000
Message-ID: <141224.c947474988@nixpkgs.nixlore.dev>
In-Reply-To: <141224@nixpkgs.nixlore.dev>
References: <141224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141224#issuecomment-947474988
X-GitHub-Login: putchar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello 
I may be missing something but i still have the error mentioned above

metadata:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.12, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11pre323695.9aeeb7574fb, nixos-hardware"`
 - channels(putchar): `"home-manager, nixos-21.11pre322215.9bf75dd50b7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```nix
    virtualisation = {
      libvirtd = {
        enable = true;
        qemuSwtpm = true;
        qemuOvmf = true;
        qemuOvmfPackage = pkgs.OVMFFull;
      };
    };

    environment.sessionVariables.VAGRANT_DEFAULT_PROVIDER = [ "libvirt" ];
    environment.sessionVariables.LIBVIRT_DEFAULT_URI = [ "qemu:///system" ];
    environment.systemPackages = with pkgs; [
      virt-manager
      win-virtio
      vagrant
    ];

    users.users.putchar = {
      extraGroups = [
        "libvirtd"
        "kvm"
        "qemu-libvirtd"
      ];
    };
```



![image](https://user-images.githubusercontent.com/8208767/138063886-98d63f95-e541-41de-96af-837c16dcf03c.png)




EDIT: 
after checking the status of libvirtd.service i got the following:
```
○ libvirtd.service - Virtualization daemon
     Loaded: loaded (/etc/systemd/system/libvirtd.service; linked; vendor preset: enabled)
    Drop-In: /nix/store/2ccch35vrdzwf1an3r94a3p9agvpgdy3-system-units/libvirtd.service.d
             └─overrides.conf
     Active: inactive (dead) since Wed 2021-10-20 11:33:08 CEST; 16min ago
TriggeredBy: ● libvirtd-ro.socket
             ● libvirtd.socket
             ● libvirtd-admin.socket
       Docs: man:libvirtd(8)
             https://libvirt.org
    Process: 1611 ExecStart=/nix/store/8lbsz5s71cpg7riy67kdj9l136lnybnh-libvirt-7.8.0/sbin/libvirtd $LIBVIRTD_ARGS (code=exited, status=0/SUCCESS)
   Main PID: 1611 (code=exited, status=0/SUCCESS)
         IP: 8.0K in, 7.3K out
         IO: 122.1M read, 227.1M written
      Tasks: 2 (limit: 32768)
     Memory: 72.0M
        CPU: 2.980s
     CGroup: /system.slice/libvirtd.service
             ├─1941 /nix/store/xb0i8v8br6iis81cmd35cxvhjny6dkmm-dnsmasq-2.85/bin/dnsmasq --conf-file=/var/lib/libvirt/dnsmasq/default.conf --leasefile-ro --dhcp-script=/nix/store/8lbsz5s71cpg7riy67kdj9l136lnybnh-libvirt-7.8.0/libexec/libvirt_leaseshelper
             └─1942 /nix/store/xb0i8v8br6iis81cmd35cxvhjny6dkmm-dnsmasq-2.85/bin/dnsmasq --conf-file=/var/lib/libvirt/dnsmasq/default.conf --leasefile-ro --dhcp-script=/nix/store/8lbsz5s71cpg7riy67kdj9l136lnybnh-libvirt-7.8.0/libexec/libvirt_leaseshelper
```

and when i check the env variable inside `store/2ccch35vrdzwf1an3r94a3p9agvpgdy3-system-units/libvirtd.service.d` i cannot find the path of `swtpm`

```
[ λ store/2ccch35vrdzwf1an3r94a3p9agvpgdy3-system-units/libvirtd.service.d ]
11:52 $ cat overrides.conf
[Unit]
After=libvirtd-config.service
Requires=libvirtd-config.service

[Service]
Environment="LIBVIRTD_ARGS='--config' '/nix/store/rrvnrgk5s0n6wh3l6fqgny5cm1l6h6ca-libvirtd.conf' '--timeout' '120'"
Environment="LOCALE_ARCHIVE=/nix/store/ccxz84hrxlvrmwy1sw7klzg90q5v9k1w-glibc-locales-2.33-50/lib/locale/locale-archive"
Environment="PATH=/nix/store/f0n7f930xvlps710n52np2f1skwj6p90-qemu-6.1.0/bin:/nix/store/xyn0240zrpprnspg3n0fi8c8aw5bq0mr-coreutils-8.32/bin:/nix/store/1nq62klcc9n2jv2ixaf77makkzdcghrh-findutils-4.8.0/bin:/nix/store/xxgddhdi57bbgd1yxza44plq6krjmiz1-gnugrep-3.6/bin:/nix/store/dy4ylp9439la4lq35ah2mj80fi87pk4w-gnused-4.8/bin:/nix/store/27855idyr8dkmh0xrzg7jln7a3fa7viy-systemd-249.4/bin:/nix/store/f0n7f930xvlps710n52np2f1skwj6p90-qemu-6.1.0/sbin:/nix/store/xyn0240zrpprnspg3n0fi8c8aw5bq0mr-coreutils-8.32/sbin:/nix/store/1nq62klcc9n2jv2ixaf77makkzdcghrh-findutils-4.8.0/sbin:/nix/store/xxgddhdi57bbgd1yxza44plq6krjmiz1-gnugrep-3.6/sbin:/nix/store/dy4ylp9439la4lq35ah2mj80fi87pk4w-gnused-4.8/sbin:/nix/store/27855idyr8dkmh0xrzg7jln7a3fa7viy-systemd-249.4/sbin"
Environment="TZDIR=/nix/store/x629s2442r2qfa3834rl4iqrai24fym6-tzdata-2021a/share/zoneinfo"

X-RestartIfChanged=false


KillMode=process
Restart=no
Type=notify




[ λ store/2ccch35vrdzwf1an3r94a3p9agvpgdy3-system-units/libvirtd.service.d ]
11:52 $ grep "swtpm" overrides.conf

```

@witchof0x20  perhaps you know what is not working in my setup

edit : 21-10-2021 it seems to be working now.
