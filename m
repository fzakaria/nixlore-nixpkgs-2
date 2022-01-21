From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wine-wayland: added derivation for building the experimental Wayland driver for Wine
Date: Fri, 21 Jan 2022 04:42:56 +0000
Message-ID: <153932.c1018175469@nixpkgs.nixlore.dev>
In-Reply-To: <153932@nixpkgs.nixlore.dev>
References: <153932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153932#issuecomment-1018175469
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up following @FlorianFranzen's suggestion anyways, as I needed a way to work around the following issue, where the 32-bit version of the `vkd3d` library wouldn't get linked appropriately, as it was being added internally through `callPackage`. Since this change would cause the aforementioned rebuilds anyways, I followed through with the rest of the suggestions as well.

```
checking for -lvkd3d... not found
checking for -lvkd3d-shader... not found
configure: error: vkd3d 32-bit development files not found (or too old), Direct3D 12 won't be supported.
This is an error since --with-vkd3d was requested.
error: builder for '/nix/store/iflxwk0ab0b5vf74yjwhhxkwqbhq4vjm-wine-wow-7.0-rc2-wayland.drv' failed with exit code 1
```
