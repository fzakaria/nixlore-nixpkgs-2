From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HDMI display stucks on `Starting Kernel ...` on Raspberry Pi 3 Model B V1.2
Date: Sat, 19 Jun 2021 18:03:45 +0000
Message-ID: <104609.c864443647@nixpkgs.nixlore.dev>
In-Reply-To: <104609@nixpkgs.nixlore.dev>
References: <104609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104609#issuecomment-864443647
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tryied with my raspberry pi who was working

Before adding setting this kernel i had `nix-shell -p nix-info --run "nix-info -m"`
 - system: `"aarch64-linux"`
 - host os: `Linux 5.4.122, NixOS, 20.09.4331.686720050c3 (Nightingale)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-20.09.4331.686720050c3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 

Then i added to by configuration
```nix
{ pkgs, ... }:

{
  boot.kernelPackages = pkgs.linuxPackages_5_10;
}
```

Full configuration is here https://gitlab.com/pinage404/dotfiles/-/blob/8123e53bf0da837a0158304de82db6dd561027a4/nixos/machine/raspberry_pi_3_b_black/configuration.nix

And apply with `nixos-rebuild boot && shutdown -r`

But with the new kernel, it doesn't work (stucks on `Starting Kernel ...` and SSH does respond, i think it doesn't complete the boot)
