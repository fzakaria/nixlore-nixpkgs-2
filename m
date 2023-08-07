From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_xanmod_latest.ddcci-driver
Date: Mon, 07 Aug 2023 18:58:30 +0000
Message-ID: <245395.c1668423796@nixpkgs.nixlore.dev>
In-Reply-To: <245395@nixpkgs.nixlore.dev>
References: <245395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245395#issuecomment-1668423796
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mr is [available](https://gitlab.com/ddcci-driver-linux/ddcci-driver-linux/-/merge_requests/13) so it's a matter of fetching and patching

Hello, how do you make an overlay for a kernel module ?

I’ve tried 

```nix
  nixpkgs.overlays = [
    (self: super: {
      linuxPackages_zen = super.linuxPackages_zen.extend (kself: ksuper: {
        ddcci_driver = ksuper.ddcci-driver.overrideAttrs (oldAttrs: {
          patches =
            (oldAttrs.patches or [])
            ++ [
              (super.fetchpatch {
                url = "https://gitlab.com/ddcci-driver-linux/ddcci-driver-linux/-/merge_requests/13.patch";
                hash = lib.fakeHash;
              })
            ];
        });
      });
    })
  ];

```
but can’t get it to work (it doesn’t change the package nor fetch the patch). I’ve searched for examples or tutorials but haven’t found any :confused:
