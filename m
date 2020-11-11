From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 20.09 will not work on the current gen of Dell XPS 13 (kernel regression)
Date: Wed, 11 Nov 2020 07:38:57 +0000
Message-ID: <102190.c725260826@nixpkgs.nixlore.dev>
In-Reply-To: <102190@nixpkgs.nixlore.dev>
References: <102190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102190#issuecomment-725260826
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not a great solution, but you can also generate an installer iso from a configuration.nix, and just specify a later version in the configuration. This would require a separate machine, but it's possible.

https://nixos.wiki/wiki/Creating_a_NixOS_live_CD

to create a graphical installer using the latest kernel
```
# iso.nix
{config, pkgs, ...}:
{
  imports = [
    <nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5-new-kernel.nix>

    # Provide an initial copy of the NixOS channel so that the user
    # doesn't need to run "nix-channel --update" first.
    <nixpkgs/nixos/modules/installer/cd-dvd/channel.nix>
  ];
}
```
```
nix-build '<nixpkgs/nixos>' -A config.system.build.isoImage -I nixos-config=iso.nix
```
