From: "rsa4046" <rsa4046@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canon-cups-ufr2 can't find rastertoufr2
Date: Mon, 04 Jul 2022 12:23:29 +0000
Message-ID: <174630.c1173758088@nixpkgs.nixlore.dev>
In-Reply-To: <174630@nixpkgs.nixlore.dev>
References: <174630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174630#issuecomment-1173758088
X-GitHub-Login: rsa4046
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have essentially the identical issue with `canon-cups-ufr2` as described by @nmccarty (my portion of `configuration.nix` is the same): `cups` finds and adds the printer (an `imageCLASS MF445dw`) and its `Canon MF440 Series UFR II` driver successfully, but then fails with status,

    
    Idle - "File "/nix/store/bj5s6j8bs4q692syp8cxi5y49yjj70hc-cups-progs/lib/cups/filter/rastertoufr2" not available: No such file or directory"
    
And the `rastertoufr2` filter is indeed MIA:

    $ find /nix/store/bj5s6j8bs4q692syp8cxi5y49yjj70hc-cups-progs | grep rasterto
    /nix/store/bj5s6j8bs4q692syp8cxi5y49yjj70hc-cups-progs/lib/cups/filter/.rastertopclx-wrapped
    /nix/store/bj5s6j8bs4q692syp8cxi5y49yjj70hc-cups-progs/lib/cups/filter/.rastertops-wrapped
    /nix/store/bj5s6j8bs4q692syp8cxi5y49yjj70hc-cups-progs/lib/cups/filter/rastertopwg
    /nix/store/bj5s6j8bs4q692syp8cxi5y49yjj70hc-cups-progs/lib/cups/filter/rastertohp
    /nix/store/bj5s6j8bs4q692syp8cxi5y49yjj70hc-cups-progs/lib/cups/filter/rastertopclx
    /nix/store/bj5s6j8bs4q692syp8cxi5y49yjj70hc-cups-progs/lib/cups/filter/.rastertopdf-wrapped
    /nix/store/bj5s6j8bs4q692syp8cxi5y49yjj70hc-cups-progs/lib/cups/filter/rastertops
    /nix/store/bj5s6j8bs4q692syp8cxi5y49yjj70hc-cups-progs/lib/cups/filter/.rastertoescpx-wrapped
    /nix/store/bj5s6j8bs4q692syp8cxi5y49yjj70hc-cups-progs/lib/cups/filter/.rastertopclm-wrapped
    /nix/store/bj5s6j8bs4q692syp8cxi5y49yjj70hc-cups-progs/lib/cups/filter/rastertoescpx
    /nix/store/bj5s6j8bs4q692syp8cxi5y49yjj70hc-cups-progs/lib/cups/filter/rastertopdf
    /nix/store/bj5s6j8bs4q692syp8cxi5y49yjj70hc-cups-progs/lib/cups/filter/rastertopclm
    /nix/store/bj5s6j8bs4q692syp8cxi5y49yjj70hc-cups-progs/lib/cups/filter/rastertolabel
    /nix/store/bj5s6j8bs4q692syp8cxi5y49yjj70hc-cups-progs/lib/cups/filter/rastertoepson
    

But I downloaded the latest driver from CANON (`UFR II/UFRII LT Printer Driver for Linux V5.50`) and the filter _is_ indeed there:

    $ tar --strip-components=3 -xf linux-UFRII-drv-v550-us-00.tar.gz linux-UFRII-drv-v550-us/x64/RPM/cnrdrvcups-ufr2-us-5.50-1.00.x86_64.rpm
    $ rpm2targz cnrdrvcups-ufr2-us-5.50-1.00.x86_64.rpm
    $ tar -tf ./cnrdrvcups-ufr2-us-5.50-1.00.x86_64.tar.gz | grep rastertoufr2
    ./usr/lib/cups/filter/rastertoufr2


---

My system:

    
    $ sudo nix-info -m
     - system: `"x86_64-linux"`
     - host os: `Linux 5.15.49, NixOS, 22.05 (Quokka), 22.05.1257.cd90e773eae`
     - multi-user?: `yes`
     - sandbox: `yes`
     - version: `nix-env (Nix) 2.8.1`
     - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Thanks to all --
