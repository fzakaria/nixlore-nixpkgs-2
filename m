From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio impure, causes glibc errors
Date: Tue, 31 May 2022 15:49:36 +0000
Message-ID: <175290.c1142310417@nixpkgs.nixlore.dev>
In-Reply-To: <175290@nixpkgs.nixlore.dev>
References: <175290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175290#issuecomment-1142310417
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @IvarWithoutBones What glibc version did you use to fix this? Could you please provide instructions on how to fix this?

I made my system use glibc from my local nixpkgs checkout so its consistent with the one in the package as follows:

```bash
~/nix/nixpkgs > nixos-rebuild switch --override-input nixpkgs .
~/nix/nixpkgs > reboot
~/nix/nixpkgs > nix build -Lf . esphome
~/nix/nixpkgs > ./result/bin/esphome
```

If you update your system to use the same version of glibc as the `nixpkgs` flake registry entry it should work as well, so I expect this problem might go away with a regular system upgrade.
