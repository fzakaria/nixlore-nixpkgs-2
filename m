From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Includes the necessary patches for the build in the 5.10 kernel
Date: Wed, 20 Jan 2021 09:07:03 +0000
Message-ID: <108285.c763453032@nixpkgs.nixlore.dev>
In-Reply-To: <108285@nixpkgs.nixlore.dev>
References: <108285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108285#issuecomment-763453032
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guys, I think I managed to fix the errors, it seems that there was something with the drm patch that was failing in the `vbox_ttm.c` file plus some other QT things that I was messing with.

I used a fragment of Sergio's git patch(https://github.com/sergiomb2/VirtualBox/commit/b6c765d693a0833b94cb2e91b32842570c3458d2) and it worked via `nix-build`, I switched to unstable banch and cherry-picked the current commit, I will leave it here doing it's magic and report it as soon as it finish.

For testing you can use a override, overlay or just cherry-pick the latest commit.

Example with override in `configuration.nix`:

```nix
nixpkgs = {
    config = {
      allowUnfree = true;
      packageOverrides = pkgs: rec {
        virtualbox = pkgs.virtualbox.overrideAttrs (attrs: {
          patches = attrs.patches
            ++ [ /root/linux-5.10-r0drv-memobj-fix-r0.patch /root/linux-5.10-regops.patch /root/linux-5.10-drm.patch ];
        });
        #xen = pkgs.xen.overrideAttrs (attrs: {
        #  patches = attrs.patches
        #    ++ [ /root/xen-tools-4.13.0-ipxe-gcc10.patch ];
        #});
      };
    };
  };
```

Make sure to have the files at the described path.
