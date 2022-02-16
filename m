From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modprobe options in stage-1
Date: Wed, 16 Feb 2022 13:48:25 +0000
Message-ID: <157839.c1041509807@nixpkgs.nixlore.dev>
In-Reply-To: <157839@nixpkgs.nixlore.dev>
References: <157839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157839#issuecomment-1041509807
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably helps to show relevant parts of my `boot.*` options:
```
{
    boot = {
        initrd.availableKernelModules = [ "usbhid" "hid_generic" "dm-snapshot" "xhci_pci" "ahci" "sd_mod" "dm_integrity"];
        kernelModules = [ "vhost-net" ];
        blacklistedKernelModules = [ "mac_hid" "atkbd" ];
        extraModulePackages = [ ];

        luks.forceLuksSupportInInitrd = true;

        extraUtilsCommands = ''
            copy_bin_and_libs ${pkgs.cryptsetup}/bin/integritysetup
        '';
        extraUtilsCommandsTest = ''
            $out/bin/integritysetup --help | grep bitmap
        '';
        preLVMCommands = ''
            cryptsetup open --type luks2 --allow-discards /dev/sda2 ssd
            integritysetup --allow-discards open -B /dev/mapper/ssd ssd-int
        '';
    };

    hardware = {
        cpu.intel.updateMicrocode = true;
        firmware = [ pkgs.firmwareLinuxNonfree ];
    };
}
```
