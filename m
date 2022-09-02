From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pin nixpkgs registry to pkgs.path via nix.settings.registry
Date: Fri, 02 Sep 2022 08:14:04 +0000
Message-ID: <189113.rc961408313@nixpkgs.nixlore.dev>
In-Reply-To: <189113.patch.c40da01e17c9@nixpkgs.nixlore.dev>
References: <189113@nixpkgs.nixlore.dev> <189113.patch.c40da01e17c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189113#discussion_r961408313
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/channel.nix b/nixos/modules/installer/cd-dvd/channel.nix
> @@ -31,6 +31,7 @@ let
>  in
>  
>  {
> +  nix.registry.nixpkgs.flake = (import (pkgs.path + "/flake.nix")).outputs { self.outPath = pkgs.path; };

If we had `callLocklessFlake` we would essentially do this:
```nix
{
  nix.registry.nixpkgs.flake = let
    self = { outPath = pkgs.path; } // (import (pkgs.path + "/flake.nix")).outputs { inherit self; };
  in self;
}
```
But I get this error then:
```
$ nix-build nixos/release.nix -A iso_minimal
error: A definition for option `nix.registry.nixpkgs.to.path' is not of type `string or signed integer or boolean or package'. Definition values:
       - In `/home/louis/perso/nixpkgs/master/nixos/modules/services/misc/nix-daemon.nix': /home/louis/perso/nixpkgs/master
```
So we should use `builtins.path` to make it pure:
```nix
{
  nix.registry.nixpkgs.flake = let
    self = { outPath = builtins.path { name = "nixpkgs"; path = pkgs.path; }; } // (import (pkgs.path + "/flake.nix")).outputs { inherit self; };
  in self;
}
```
At which point it appears to eval correctly. Now [since `flake` is a shortcut anyways](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/nixos/modules/services/misc/nix-daemon.nix#L434), we can conclude that it's equivalent to this:
```suggestion
  nix.registry.nixpkgs.to = {
    type = "path";
    path = builtins.path { name = "source"; path = pkgs.path; };                                                                                             
  };
```
[I already use a similar trick in my config but I don't know if there's a better way.](https://github.com/lourkeur/config/blob/59fb205daf177056ef98481040540c446817d168/nixos/profiles/misc/link-channels.nix#L17)

Or we could go the imperative route. What do you think?

EDIT: I changed the path name to "source" because it seems that otherwise we incur an unnecessary copying step.
