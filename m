From: "Dessix" <Dessix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia drivers with linuxPackages_latest
Date: Tue, 02 May 2023 19:26:59 +0000
Message-ID: <221035.c1532028756@nixpkgs.nixlore.dev>
In-Reply-To: <221035@nixpkgs.nixlore.dev>
References: <221035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221035#issuecomment-1532028756
X-GitHub-Login: Dessix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had success with:
```nix
let
  unstable = import <nixos-unstable> {
    config = {
      allowUnfree = true;
      allowUnfreePredicate = (pkg: true);
    };
  };
in
{
  # ...
  boot.kernelPackages = unstable.linuxPackages_latest;
  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.latest;
  # ...
}
```
But that relies on jumping to the unstable kernel, which may not be something you want to deal with.
