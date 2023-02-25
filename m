From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/etc/fish/nixos-env-preinit.fish` is run after fish-internal `config.fish`, destroying `$fish_function_path`
Date: Sat, 25 Feb 2023 19:08:42 +0000
Message-ID: <218306.c1445184425@nixpkgs.nixlore.dev>
In-Reply-To: <218306@nixpkgs.nixlore.dev>
References: <218306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218306#issuecomment-1445184425
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll look into this when I get a chance, but I notably cannot reproduce this with the same configuration you have set up:

```
$ echo $fish_function_path
/Users/winter/.config/fish/functions /nix/store/zdndayx0blswvg332xx3bi2c03gwmcdc-fish-3.6.0/etc/fish/functions /Users/winter/.local/share/fish/vendor_functions.d /Users/winter/.nix-profile/share/fish/vendor_functions.d /run/current-system/sw/share/fish/vendor_functions.d /nix/var/nix/profiles/default/share/fish/vendor_functions.d /Users/winter/.nix-profile/etc/fish/functions /run/current-system/sw/etc/fish/functions /nix/var/nix/profiles/default/etc/fish/functions /Users/winter/.nix-profile/share/fish/vendor_functions.d /run/current-system/sw/share/fish/vendor_functions.d /nix/var/nix/profiles/default/share/fish/vendor_functions.d /nix/store/zdndayx0blswvg332xx3bi2c03gwmcdc-fish-3.6.0/share/fish/vendor_functions.d /nix/store/zdndayx0blswvg332xx3bi2c03gwmcdc-fish-3.6.0/share/fish/functions
```

Given this, I feel like there's more to the issue, though I don't know what 🤔
