From: "ReplayCoding" <ReplayCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa-git
Date: Thu, 24 Mar 2022 23:09:23 +0000
Message-ID: <165636.c1078467203@nixpkgs.nixlore.dev>
In-Reply-To: <165636@nixpkgs.nixlore.dev>
References: <165636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165636#issuecomment-1078467203
X-GitHub-Login: ReplayCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can set the undocumented NixOS options `hardware.opengl.package` and `package32` to the `drivers` output of the mesa derivation which will make applications load custom drivers. The dependency on mesa that applications have is just a loader for these drivers.
```nix
  hardware.opengl = {
    enable = true;
    package = pkgs.mesa-custom.drivers;
    package32 = pkgs.pkgsi686Linux.mesa-custom.drivers;
  };
```
