From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipp: 3.6.0 -> 3.6.1
Date: Sat, 12 Mar 2022 12:13:39 +0000
Message-ID: <163612.rc825293008@nixpkgs.nixlore.dev>
In-Reply-To: <163612.rc825290819@nixpkgs.nixlore.dev>
References: <163612@nixpkgs.nixlore.dev> <163612.rc825290819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163612#discussion_r825293008
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sipp/default.nix b/pkgs/development/tools/misc/sipp/default.nix
> @@ -1,29 +1,30 @@
> [...]
>  
> -  postInstall = ''
> -    mkdir -pv $out/share/pcap
> -    cp pcap/* $out/share/pcap
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv sipp $out/bin
>    '';

Hm, not on my side. If I omit it it results in:

```
install flags: SHELL=/nix/store/vssrny41k0mr33jclrrn67rxhbdpwrr0-bash-5.1-p12/bin/bash install
[  0%] Built target version
Consolidate compiler generated dependencies of target sipp
[100%] Built target sipp
Install the project...
-- Install configuration: ""
CMake Error at cmake_install.cmake:41 (file):
  file cannot create directory: /var/empty/local/bin.  Maybe need
  administrative privileges.


make: *** [Makefile:100: install] Error 1
error: builder for '/nix/store/nhfx0678cw62r5sih0giwz2v5k5yk5cr-sipp-3.6.1.drv' failed with exit code 2;
       last 10 log lines:
       > Consolidate compiler generated dependencies of target sipp
       > [100%] Built target sipp
       > Install the project...
       > -- Install configuration: ""
       > CMake Error at cmake_install.cmake:41 (file):
       >   file cannot create directory: /var/empty/local/bin.  Maybe need
       >   administrative privileges.
       >
       >
       > make: *** [Makefile:100: install] Error 1

```
