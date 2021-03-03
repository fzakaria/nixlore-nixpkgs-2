From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernelPatches - patches don't apply? "diff: no such file or directory"
Date: Wed, 03 Mar 2021 21:10:21 +0000
Message-ID: <115015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115015
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

```nix
{ pkgs, lib, config, ...}:
{
    config = {
      # ...
      boot.kernelPackages = lib.mkForce pkgs.linuxPackages_latest;
      boot.kernelPatches = [{
        name = "pinebook-disable-dp";

        # https://patchwork.kernel.org/project/linux-rockchip/patch/20200924063042.41545-1-jhp@endlessos.org/
        patch = ''
          diff --git a/arch/arm64/boot/dts/rockchip/rk3399-pinebook-pro.dts b/arch/arm64/boot/dts/rockchip/rk3399-pinebook-pro.dts
          index 06d48338c836..d624c595c533 100644
          --- a/arch/arm64/boot/dts/rockchip/rk3399-pinebook-pro.dts
          +++ b/arch/arm64/boot/dts/rockchip/rk3399-pinebook-pro.dts
          @@ -380,7 +380,7 @@  mains_charger: dc-charger {
          };
          
          &cdn_dp {
          -	status = "okay";
          +	status = "disabled";
          };
          
          &cpu_b0 {
        '';
      }];
    };
}
```

results in:

```
linux-config> patching script interpreter paths in scripts/ld-version.sh                                                              
linux-config> scripts/ld-version.sh: interpreter directive changed from "#!/usr/bin/awk -f" to "/nix/store/lr892zp6955x0ggk5z17ccl0wi7
96r9b-gawk-5.1.0/bin/awk -f"                                                                                                          
linux-config> applying patch /nix/store/mnlqwys9dxznjcvq4w3s0435s9ql8qv8-bridge-stp-helper.patch                                      
linux-config> patching file net/bridge/br_private.h                                                                                   
linux-config> Hunk #1 succeeded at 46 with fuzz 2 (offset 7 lines).                                                                   
linux-config> applying patch /nix/store/mbz5gln1q4swlzmqs2399br98qjif9kn-request-key-helper.patch                                     
linux-config> patching file security/keys/request_key.c                                                                               
linux-config> applying patch diff                                                                                                     
linux-config> /nix/store/7prnyvk0p8i298b7171bkbdr1kj192kn-stdenv-linux/setup: line 960: diff: No such file or directory               
error: --- Error --- nix-daemon                                                                                                       
builder for '/nix/store/3mfwpy1kmywhb04kkz87mnqmfi9kilb2-linux-config-5.11.2.drv' failed with exit code 1; last 10 log lines:         
  stripping FHS paths in `./sound/Makefile'...                                                                                        
  patching script interpreter paths in scripts/ld-version.sh                                                                          
  scripts/ld-version.sh: interpreter directive changed from "#!/usr/bin/awk -f" to "/nix/store/lr892zp6955x0ggk5z17ccl0wi796r9b-gawk-5
.1.0/bin/awk -f"                                                                                                                      
  applying patch /nix/store/mnlqwys9dxznjcvq4w3s0435s9ql8qv8-bridge-stp-helper.patch                                                  
  patching file net/bridge/br_private.h                                                                                               
  Hunk #1 succeeded at 46 with fuzz 2 (offset 7 lines).                                                                               
  applying patch /nix/store/mbz5gln1q4swlzmqs2399br98qjif9kn-request-key-helper.patch                                                 
  patching file security/keys/request_key.c                                                                                           
  applying patch diff                                                                                                                 
  /nix/store/7prnyvk0p8i298b7171bkbdr1kj192kn-stdenv-linux/setup: line 960: diff: No such file or director
```

**To Reproduce**
Steps to reproduce the behavior:
1. Try to specify a patch in `boot.kernelPatches`

**Expected behavior**
It works.

This is on `nixos-unstable-small`: e061350a361df9667490c5914fb72a58dd927bca but I see IRC logs of people hitting this in 2019 and 2020.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115015
