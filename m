From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/logiops init
Date: Sat, 28 Aug 2021 07:56:05 +0000
Message-ID: <124158.rc697832403@nixpkgs.nixlore.dev>
In-Reply-To: <124158.rc637955865@nixpkgs.nixlore.dev>
References: <124158@nixpkgs.nixlore.dev> <124158.rc637955865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124158#discussion_r697832403
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,139 @@
> [...]
> +    #     <link xlink:href="https://github.com/PixlOne/logiops/wiki/Configuration"/>
> +    #     for supported values.
> +    #   '';
> +    # };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.logiops = {

I must admit I haven't the foggiest clue how I would reuse the upstream systemd unit and then customize it, but I agree that it is a better approach. I am very keen to learn, though!

[Initially, my derivation wouldn't build because the upstream unit file installation failed](https://github.com/NixOS/nixpkgs/issues/122208#issuecomment-840444771), so I looked around `nixpkgs` for what other packages had done and found this: https://github.com/NixOS/nixpkgs/blob/85784a66c8848de93c6ee3d0fb47ec425491f404/pkgs/servers/monitoring/icinga2/no-systemd-service.patch, and I copied that approach. Specifically, when I don't apply my CMake patch, the error I get is:
```
…
[ 93%] Building CXX object src/logid/CMakeFiles/logid.dir/util/worker_thread.cpp.o
[ 95%] Building CXX object src/logid/CMakeFiles/logid.dir/util/task.cpp.o
[ 96%] Building CXX object src/logid/CMakeFiles/logid.dir/util/thread.cpp.o
[ 98%] Building CXX object src/logid/CMakeFiles/logid.dir/util/ExceptionHandler.cpp.o
[100%] Linking CXX executable ../../logid
[100%] Built target logid
installing
install flags: SHELL=/nix/store/xvvgw9sb8wk6d2c0j3ybn7sll67s3s4z-bash-4.4-p23/bin/bash install
[100%] Built target logid
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/vi59a2gy74cg81vd2smk920jiqz36nvl-logiops-0.2.3/bin/logid
CMake Error at src/logid/cmake_install.cmake:70 (file):
  file cannot create directory:
  /nix/store/71lqc2a8cslg4wxj6ypla7gvflphjhn0-systemd-247.6/lib/systemd/system.
  Maybe need administrative privileges.
Call Stack (most recent call first):
  cmake_install.cmake:47 (include)


make: *** [Makefile:105: install] Error 1
builder for '/nix/store/hjxy35w6xkwb5hivml15y9m7kwng0x90-logiops-0.2.3.drv' failed with exit code 2
cannot build derivation '/nix/store/diz9yg8vxxaisfdisiqxhpm5fazsx8pf-unit-logiops.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x88mi1xav2csv6n5nzdf4xwc9hl8gj2f-system-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i6s5n1700gcq8xlqxwj57cfabh3h74rn-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/67l36cbh1gfxnh2xig67y3v5hmwm37dv-nixos-system-monarch-21.05.2549.a1007637cea.drv': 1 dependencies couldn't be built
error: build of '/nix/store/67l36cbh1gfxnh2xig67y3v5hmwm37dv-nixos-system-monarch-21.05.2549.a1007637cea.drv' failed
```
