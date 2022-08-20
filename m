From: "josqu4red" <josqu4red@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error when setting console keymap to fr-bepo
Date: Sat, 20 Aug 2022 18:08:55 +0000
Message-ID: <182631.c1221378703@nixpkgs.nixlore.dev>
In-Reply-To: <182631@nixpkgs.nixlore.dev>
References: <182631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182631#issuecomment-1221378703
X-GitHub-Login: josqu4red
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to hit the same issue with `fr` keymap with a similar setup: same locales settings (en_US as default, fr_FR for all LC_),
```
services.xserver.layout = "fr";
console.useXkbConfig = true;
```
instead of 
```
console.keyMap = "fr";
```

```
nixos-rebuild build --flake .
building the system configuration...
warning: Git tree '/home/jamiez/nix-config' is dirty
error: builder for '/nix/store/skfnbbgy3r4ks2da1s2gkh4xivr3p4hg-keymap.drv' failed with exit code 1;
       last 9 log lines:
       > unknown keysym 'trademark'
       > unknown keysym 'trademark'
       > unknown keysym 'trademark'
       > unknown keysym 'trademark'
       > unknown keysym 'trademark'
       > unknown keysym 'trademark'
       > unknown keysym 'trademark'
       > unknown keysym 'trademark'
       > lk_add_key called with bad keycode -1
       For full logs, run 'nix log /nix/store/skfnbbgy3r4ks2da1s2gkh4xivr3p4hg-keymap.drv'.
error: 1 dependencies of derivation '/nix/store/hwy2v6j8mihj5nada4mnvwnqxc5mdqim-stage-1-init.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/my0n7piqpazp84g22l4hpd5vswkgswxz-initrd-linux-5.15.60.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fmnilk2xv4xzgi2qmmggx66yy5i89wj3-nixos-system-boson-22.05.20220819.00e376e.drv' failed to build
```

@killruana's  `LC_ALL` trick works around the issue.
