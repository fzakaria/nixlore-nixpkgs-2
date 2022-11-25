From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: tianocore/edk2 (ovmf uefi) update breaks qemu/kvm vm's
Date: Fri, 25 Nov 2022 18:57:06 +0000
Message-ID: <164064.c1327791952@nixpkgs.nixlore.dev>
In-Reply-To: <164064@nixpkgs.nixlore.dev>
References: <164064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164064#issuecomment-1327791952
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pshirshov, thanks for the investigation.  Disabling `csmSupport` worked for me too.

@putchar, can you recommend what I should do next here?  OVMFFull comes from:

```nix
nixpkgs/pkgs/top-level/all-packages.nix
{ 
  OVMF = callPackage ../applications/virtualization/OVMF { };
  OVMFFull = callPackage ../applications/virtualization/OVMF {
    secureBoot = true;
    csmSupport = true;
    httpSupport = true;
    tpmSupport = true;
  };
}
```

Reading through the bugzilla link above, it looks like the OVMF devs themselves recommend disabling CSM (compatibility support module, i.e. bios emulation).  This would be a breaking change but I find myself agreeing with their reasoning--why would you want SeaBIOS handling part of your OVMF stack when you can just switch the vm to SeaBIOS?  Alternatively I can just introduce an `OVMFSecure` attribute with only `secureBoot` and `tpmSupport` enabled; this will handle the common case for people wanting to run win11 vm's.
