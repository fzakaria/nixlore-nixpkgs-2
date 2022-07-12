From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `documentation.nixos.includeAllModules = true` causes infinite recursion
Date: Tue, 12 Jul 2022 09:38:24 +0000
Message-ID: <181009.c1181545091@nixpkgs.nixlore.dev>
In-Reply-To: <181009@nixpkgs.nixlore.dev>
References: <181009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181009#issuecomment-1181545091
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation, I was able to reproduce it. The `lollypops` module has no `enable` option because it has only very minimal config and is only there to define options, this is [all it does](https://github.com/pinpox/lollypops/blob/main/module.nix#L108-L110)
```nix
  config = {
     environment.systemPackages = with pkgs; [ rsync ];
  };
```
I think putting that behind an enable option would not make much difference?

The infinite recursion still persists e.g. on kartoffel. I added: `restic-exporter.nixosModules.default` below [this line](https://github.com/pinpox/nixos/blob/main/flake.nix#L154) and removed the import in all other places.

I don't want to bother you too much, but don't really know where else to ask and think this might be helpful for other users using flake with modules:
Since there is a `nixosModules."<name>" = { config }: { options = {}; config = {}; }; ` output in the flake [output schema](https://nixos.wiki/wiki/Flakes#Output_schema) spec, how are modules defined here supposed to be used? I don't mind rewriting parts of my config or of the lollypops module to do things The Correct Way™ but would like to make module separate from my system configuration so it can be imported and reused as a separate problem and don't know how to do that without using specialArgs or without creating a circular dependency. Just relying non-strict evaluation, hoping parts of the config won't be evaluated sound dangerous.

If you have any pointers on how to refactor this or tips on how to organise it better, that would be awesome.

Lastly, is there any way to just exclude the lollypops module from the documentation to avoid conflicts? While not a real solution it would at least work around the problem for now, but I suspect this problem might occur in other modules in the future with more people using imported flake modules.
