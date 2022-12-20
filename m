From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 22.3.1
Date: Tue, 20 Dec 2022 11:16:17 +0000
Message-ID: <204125.c1359202679@nixpkgs.nixlore.dev>
In-Reply-To: <204125@nixpkgs.nixlore.dev>
References: <204125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204125#issuecomment-1359202679
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
        mesa-but-better = (mesa223.mesa.override { 
          llvmPackages = self.llvmPackages_15; 
          enableOpenCL = false; 
        }).override (super.lib.optionalAttrs self.stdenv.is32bit { 
          llvmPackages = self.pkgsi686Linux.llvmPackages_15;
          enableOpenCL = false;
          stdenv = self.pkgsi686Linux.gcc11Stdenv;
          xorg = self.pkgsi686Linux.xorg;
          wayland = self.pkgsi686Linux.wayland;
          wayland-protocols = self.pkgsi686Linux.wayland-protocols;
          libdrm = self.pkgsi686Linux.libdrm;
          expat = self.pkgsi686Linux.expat;
          libelf = self.pkgsi686Linux.libelf;
        });
```
mesa223 is this PRs pkgs
this also depends on the WIP llvmPackages_15
@Atemu lmk if you need any more help
