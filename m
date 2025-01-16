From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Thu, 16 Jan 2025 10:02:32 +0000
Message-ID: <225743.c2595085617@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2595085617
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it’s worth, the camera is not working as is on my XPS 9315 with latest nixpkgs and latest kernels (6.10 to 6.12. I had many issues with those version, not just camera issues). To have it work again I selected kernel 6.6 and added this overlay:
```
boot.kernelPackages = pkgs.linuxPackages_6_6;
nixpkgs.overlays = [                                                                                                                                                                                                                         
    (self: super: {                                                                                                                                                                                                                            
      ivsc-firmware = self.callPackage (nixpkgs-camera-working + "/pkgs/os-specific/linux/firmware/ivsc-firmware/default.nix") {};                                                                                                             
      ipu6ep-camera-hal = self.callPackage (nixpkgs-camera-working + "/pkgs/development/libraries/ipu6-camera-hal/default.nix") { ipuVersion = "ipu6ep"; };                                                                                    
      ipu6-camera-bins = self.callPackage (nixpkgs-camera-working + "/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix") {};                                                                                                       
      linuxPackages_6_6 = super.linuxPackages_6_6.extend (lself: lsuper: {                                                                                                                                                                     
        ipu6-drivers = lself.callPackage (nixpkgs-camera-working + "/pkgs/os-specific/linux/ipu6-drivers/default.nix") {};                                                                                                                     
      });                                                                                                                                                                                                                                      
    })                                                                                                                                                                                                                                         
  ];
```

where `nixpkgs-camera-working` refers to commit `5633bcff0c6162b9e4b5f1264264611e950c8ec7`.

In summary I just reverted to drivers that used to work in october 2024.

Note: the fix is not perfect, sometimes I have to restart my browser to have the camera work (in october it used to work almost flawlessly). I didn’t search further.
