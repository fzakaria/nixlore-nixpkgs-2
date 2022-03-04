From: "pickfire" <pickfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bison: Test failures while building with qemu-binfmt (e.g. armv7l-linux)
Date: Fri, 04 Mar 2022 16:23:08 +0000
Message-ID: <154308.c1059311073@nixpkgs.nixlore.dev>
In-Reply-To: <154308@nixpkgs.nixlore.dev>
References: <154308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154308#issuecomment-1059311073
X-GitHub-Login: pickfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building nixos image for raspberry pi 2 using binfmt-qemu and I faced the same issue with bison tets. But I am not using nixos, I am using arch linux binfmt-qemu-static with `--argstr system armv7l-linux`. How can I solve this issue since the mentioned solutions is to tweak nixos configuration.nix and do something there, but I am not quite sure what to do on arch here. This is how I build:
```
> cat sd-image.nix 
{ ... }: {
  nixpkgs.config.allowUnsupportedSystem = true;
  imports = [
    <nixpkgs/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix>
  ];
  # put your own configuration here, for example ssh keys:
  users.extraUsers.root.openssh.authorizedKeys.keys = [
     "ssh-ed25519 ..."
  ];
}
> nix-build '<nixpkgs/nixos>' -A config.system.build.sdImage --argstr system armv7l-linux -I nixos-config=./sd-image.nix  # took roughly 2-4 hours I think on my laptop to get to the failure
```
I have installed `binfmt-qemu-static` and `qemu-user-static`, then restarted `systemd-binfmt` before building. How can I fix the issue on non-nixos?
