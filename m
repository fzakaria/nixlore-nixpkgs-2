From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extra-utils/util-linux: not reproducible
Date: Thu, 17 Nov 2022 10:42:34 +0000
Message-ID: <201145.c1318439481@nixpkgs.nixlore.dev>
In-Reply-To: <201145@nixpkgs.nixlore.dev>
References: <201145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201145#issuecomment-1318439481
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As expected, bisect was not much useful. It haven't complete yet, because many builds are very slow.

Perhaps, faster command to reproduce this is to build just `extraUtils` rather than the `toplevel` attribute:
```sh
nix-build ./nixos --arg configuration '{
  imports = [ ./nixos/modules/installer/cd-dvd/installation-cd-minimal.nix ];
}' -A config.system.build.extraUtils
nix-build --check --keep-failed "$(nix-store -q --deriver ./result)"
```
When running this with commit 636051e3534, it is reproducible.

However, reproducibilty is lost when running this with minimalist configuration:
```sh
nix-build ./nixos --arg configuration '{
  fileSystems."/" = { device = "/dev/sda1"; fsType = "ext4"; };
  boot.loader.grub.devices = [ "/dev/sda" ];
}' -A config.system.build.extraUtils
nix-build --check --keep-failed "$(nix-store -q --deriver ./result)"
```

With current nixos-unstable 85d6b3990def7eef45f4502a82496de02a02b6e8, both commands are not reproducible.

Will continue later.
