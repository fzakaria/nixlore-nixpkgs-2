From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_xanmod_latest.ddcci-driver
Date: Mon, 07 Aug 2023 19:57:20 +0000
Message-ID: <245395.c1668490819@nixpkgs.nixlore.dev>
In-Reply-To: <245395@nixpkgs.nixlore.dev>
References: <245395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245395#issuecomment-1668490819
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what's working for me. (Also I wonder why it takes more than 2 months to merge this little change):

```nix
boot = {

    kernelPackages = pkgs.linuxPackages_xanmod_latest;

    extraModulePackages = with config.boot.kernelPackages; [
      (
        ddcci-driver.overrideAttrs (o: {
          patches = (o.patches or [ ]) ++ [
            ./ddcci_semaphore_fix.patch
          ];
        })
      )
    ];

    kernelModules = [ "ddcci" ];
```
I excluded irrelevant configurations.
I know you asked for a overlays but I wonder if that's really necessary for one time use.

EDIT: for debugging I'd recommend reading what nixpkgs.overlay actually does and what the default value for nixpkgs.pkgs is
