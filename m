From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v4l2loopback: unstable-2020-04-22 -> unstable-2021-07-13, add bin output with utils
Date: Thu, 19 Aug 2021 13:36:57 +0000
Message-ID: <134311.c901922424@nixpkgs.nixlore.dev>
In-Reply-To: <134311@nixpkgs.nixlore.dev>
References: <134311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134311#issuecomment-901922424
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I am doing something wrong, but when I try to install the v4l2loopback kernel module as shown in the examples I could find, I _only_ have the utils binary in my kernel modules folder and no actual kernel module.

```nix
boot = {
  extraModulePackages = [ config.boot.kernelPackages.v4l2loopback ];
  kernelModules = [ "v4l2loopback" ];
  extraModprobeConfig = ''
    options v4l2loopback exclusive_caps=1
  '';
};
```
