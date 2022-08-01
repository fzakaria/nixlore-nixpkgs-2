From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernation resume fails when Nixos upgraded from 20.09 to 22.05
Date: Mon, 01 Aug 2022 14:53:44 +0000
Message-ID: <184568.c1201310736@nixpkgs.nixlore.dev>
In-Reply-To: <184568@nixpkgs.nixlore.dev>
References: <184568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184568#issuecomment-1201310736
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be an issue with Nvidia. 

https://forums.developer.nvidia.com/t/resume-from-hibernation-fails-with-510-60-02/211025/9
https://forums.developer.nvidia.com/t/ubuntu-20-04-installing-cuda-changes-nvidia-drivers-and-breaks-suspend/196220
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1962359

By using an older version, I can now successfully resume from hibernation. 

```
let nvdriver = pkgs.linuxPackages.nvidia_x11.overrideAttrs (oldAttrs: {
  src = pkgs.fetchurl {
    url = "https://us.download.nvidia.com/tesla/510.47.03/NVIDIA-Linux-x86_64-510.47.03.run";
    sha256 = "sha256:146nwmwn5xwa52jgmc4m1kjr0zpj7b5rqicn1ly8sc9nx3d2397j";
  };
  version = "510.47.03-a100";
});

...

  hardware.nvidia.package = nvdriver;
```
