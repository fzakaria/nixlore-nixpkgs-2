From: "peterldowns" <peterldowns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qemu 6.2.0->7.0.0 causes colima to hard-crash M1 Macbook Pro
Date: Mon, 02 May 2022 17:34:25 +0000
Message-ID: <171283.c1115157798@nixpkgs.nixlore.dev>
In-Reply-To: <171283@nixpkgs.nixlore.dev>
References: <171283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171283#issuecomment-1115157798
X-GitHub-Login: peterldowns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just about to write back in -- looks like this is fixed in lima v0.10.0, which is already released on nixpkgs master! I have tested and resolved my issue by no longer installing colima from unstable.

Unstable:
- [colima 0.3.4](https://github.com/NixOS/nixpkgs/blob/e10da1c7f542515b609f8dfbcf788f3d85b14936/pkgs/applications/virtualization/colima/default.nix)
- [lima 0.9.2](https://github.com/NixOS/nixpkgs/blob/e10da1c7f542515b609f8dfbcf788f3d85b14936/pkgs/applications/virtualization/lima/default.nix)

Master:
- [colima 0.3.4](https://github.com/NixOS/nixpkgs/blob/9db41e2ceab1ba7d33bab1d13ec6b98da7f6a9ae/pkgs/applications/virtualization/colima/default.nix)
- [lima 0.10.0](https://github.com/NixOS/nixpkgs/blob/073c11c7d305960a9267cdc8442f331e5bd5db61/pkgs/applications/virtualization/lima/default.nix)

Previous darwin configuration:
```
let
  unstable = import
    (builtins.fetchTarball "channel:nixos-unstable")
    { config = config.nixpkgs.config; };
in
# ...
unstable.colima
# ...
```
Fixed by updating to:
```
# ... no need to import unstable anymore
pkgs.colima
# ...
```

I wouldn't have expected unstable to be on a lower version the master, but hey, easy fix :) Thanks for the help!
