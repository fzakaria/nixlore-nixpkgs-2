From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Add submenu for each generation with specialisation
Date: Sun, 30 Jul 2023 04:43:44 +0000
Message-ID: <245739.c1657041407@nixpkgs.nixlore.dev>
In-Reply-To: <245739@nixpkgs.nixlore.dev>
References: <245739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245739#issuecomment-1657041407
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone want's to test this out you can do so by running
```bash
# Build the boot loader installer based on your current config
# which is needed because of device IDs and other config
nix build /etc/nixos#nixosConfigurations.$(hostname).config.system.build.installBootLoader --override-input nixpkgs github:dev-null-undefined/nixpkgs/grub-specialisations --refresh
# Then I would recommend BACKING UP your `/boot`!!
# nixos is very good at saving you but not if you destroy your boot which this possibly could do

# And run the installer script
sudo ./result /nix/var/nix/profiles/system
```

I have been booting with success.
