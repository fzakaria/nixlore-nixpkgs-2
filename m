From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building an custom install ISO with flakes
Date: Fri, 25 Jun 2021 22:23:27 +0000
Message-ID: <128130.c868862402@nixpkgs.nixlore.dev>
In-Reply-To: <128130@nixpkgs.nixlore.dev>
References: <128130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128130#issuecomment-868862402
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the crux of the problem is that the installer modules aren't exported from the nixpkgs flake - or not in any way that I can find, or that flakes can't reach into their parent flakes and access files, only values that have been exported.

This is possible, but a bit tricky. Let's presume that you have a flake with a nixos configuration already. To build an iso images, you would call `nix build .#nixosConfigurations.name-of-your-nix-config.config.system.build.isoImage`.

Now, to get such a flake, you would probably at one point in time have something like:
```nix
nixpkgs.lib.nixosSystem rec {
  inherit system;
  modules = [
    { networking.hostName = name; }
    ./boot-config.nix
  ];
}
```
And you would likely desire to make `boot-config.nix` which includes something like `<nixpkgs/nixos>/...`, which doesn't work because it's impure. The solution here is simple: add `modulesPath` to the top level args of that configuration, and then use it as prefix to include the installation media specific, predefined nix files. See the following example:
```nix
{config, pkgs, lib, modulesPath, ...}:
{
  imports = [
    (modulesPath + "/installer/cd-dvd/installation-cd-minimal.nix")
    # Provide an initial copy of the NixOS channel so that the user
    # doesn't need to run "nix-channel --update" first.
    (modulesPath +  "/installer/cd-dvd/channel.nix")
  ];
```
Does this answer your questions, or do have open points left? If so I can prepare a complete example, but that will take some time which I do not want to spare tonight.
