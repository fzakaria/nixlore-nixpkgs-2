From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n: add option for character set
Date: Sat, 08 Oct 2022 08:57:26 +0000
Message-ID: <189075.c1272270970@nixpkgs.nixlore.dev>
In-Reply-To: <189075@nixpkgs.nixlore.dev>
References: <189075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189075#issuecomment-1272270970
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually that wouldn't work, because `isUnicode` was used in two places, one at build time and one at runtime, so doing `${locale}/bin/locale` would break cross.
> 
> So we'd want to add it to initrd here:
> 
> https://github.com/NixOS/nixpkgs/blob/79d1df0c0322943098abafaf0e428ebfce8d1170/nixos/modules/system/boot/stage-1.nix#L88

Does it need some whitelisting? With https://github.com/NixOS/nixpkgs/compare/master...das-g:nixpkgs:console-detect-unicode `sudo nixos-rebuild boot -I nixpkgs=.` gives me:
```
error: output '/nix/store/zlzwxidlbqivi05awrd8zqbmgrlfbxvk-extra-utils' is not allowed to refer to the following paths:
         /nix/store/k0kcw8sgypyrx1s7nyiwg6zanlhgq3gz-glibc-2.35-163-bin
error: 1 dependencies of derivation '/nix/store/akh8h8i0jf3lczgkyvqdy8znzhi31hck-stage-1-init.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5qhamhxvjb4piry9gc3qlhvchwisvfgy-initrd-linux-5.15.72.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-nextcloud-client-3.6.0.drv-0/source': Directory not empty
[…]
error: 1 dependencies of derivation '/nix/store/a8grnljw5h6iw80b16may2x25mb5ywq6-nixos-system-nixos-22.11.git.231d0fb1324M.drv' failed to build
```
