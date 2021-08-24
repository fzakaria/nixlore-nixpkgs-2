From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-modules: fix R packages
Date: Tue, 24 Aug 2021 11:18:59 +0000
Message-ID: <128735.c904550692@nixpkgs.nixlore.dev>
In-Reply-To: <128735@nixpkgs.nixlore.dev>
References: <128735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128735#issuecomment-904550692
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] r_import
- [X] R_cache
- [X] fftwtools -breaks when I build from `nixos-unstable`, I'm not sure why it builds for @collares 
```
building '/nix/store/m3aqz28wgvwaqmn22gy67j7k362qm11h-r-fftwtools-0.9-11.drv'...
unpacking sources
unpacking source archive /nix/store/2gljkqnpkg7ixbbh45km898w9jddpr8s-fftwtools_0.9-11.tar.gz
source root is fftwtools
setting SOURCE_DATE_EPOCH to timestamp 1614607803 of file fftwtools/MD5
patching sources
configuring
building
running tests
installing
* installing *source* package 'fftwtools' ...
** package 'fftwtools' successfully unpacked and MD5 sums checked
** using staged installation
checking for gcc... /nix/store/qvv5y4fx4x879rbsbs4g27mypl9wxbb9-gcc-wrapper-10.3.0/bin/cc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether /nix/store/qvv5y4fx4x879rbsbs4g27mypl9wxbb9-gcc-wrapper-10.3.0/bin/cc accepts -g... yes
checking for /nix/store/qvv5y4fx4x879rbsbs4g27mypl9wxbb9-gcc-wrapper-10.3.0/bin/cc option to accept ISO C89... none needed
checking how to run the C preprocessor... /nix/store/qvv5y4fx4x879rbsbs4g27mypl9wxbb9-gcc-wrapper-10.3.0/bin/cc -E
checking for gcc... (cached) /nix/store/qvv5y4fx4x879rbsbs4g27mypl9wxbb9-gcc-wrapper-10.3.0/bin/cc
checking whether we are using the GNU C compiler... (cached) yes
checking whether /nix/store/qvv5y4fx4x879rbsbs4g27mypl9wxbb9-gcc-wrapper-10.3.0/bin/cc accepts -g... (cached) yes
checking for /nix/store/qvv5y4fx4x879rbsbs4g27mypl9wxbb9-gcc-wrapper-10.3.0/bin/cc option to accept ISO C89... (cached) none needed
checking for pkg-config... no
configure: error: pkg-config not found.
ERROR: configuration failed for package 'fftwtools'
* removing '/nix/store/k356day6v0fw07gfgd3cfw1jgx5rzn09-r-fftwtools-0.9-11/library/fftwtools'
```
- [ ] lwgeom - lwgeom was working on nixos-unstable, so I have reverted the changes to lwgeom. It still appears in the changelog because of the `with pkgs; [` reformatting.
