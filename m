From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add more replacements
Date: Sat, 03 Dec 2022 16:49:55 +0000
Message-ID: <204287.c1336196784@nixpkgs.nixlore.dev>
In-Reply-To: <204287@nixpkgs.nixlore.dev>
References: <204287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204287#issuecomment-1336196784
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin Is there an easy way to measure the delta in the closure size?

this doesn't change the closure size much (atleast for a minimal-ish system assuming i did the comparison correctly) but instead reduces the dependency tree size ( reducing compilation times if compiling from ex staging)

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/refs/pull/204287/head";
    # commit before the above pr
    nixpkgs-before.url = "github:NixOS/nixpkgs/7bfceb02093f2c7ea0ea7e353c99b26e9a4022fc";
  };

  outputs = inputs:
    let
      pkgs = import inputs.nixpkgs { system = "x86_64-linux"; };
      pkgs-before = import inputs.nixpkgs-before { system = "x86_64-linux"; };

      node = pkgs.nixos ({ modulesPath, ... }: {
        fileSystems."/".device = "ignore-root-device";
        boot.loader.grub.enable = false;
        imports = [
          (modulesPath + "/profiles/minimal.nix")
        ];
        networking.networkmanager = {
          enable = true;
          plugins = pkgs.lib.mkForce [];
        };
      });
      node-before = pkgs-before.nixos ({ modulesPath, ... }: {
        fileSystems."/".device = "ignore-root-device";
        boot.loader.grub.enable = false;
        imports = [
          (modulesPath + "/profiles/minimal.nix")
        ];
        networking.networkmanager = {
          enable = true;
          plugins = pkgs.lib.mkForce [];
        };
        nixpkgs.overlays = [
          (_: super: {
           # had to add this because the compilation was broken before
            stoken = super.stoken.override { withGTK3 = false; };
          })
        ];
      });

      closureInfo = pkgs.closureInfo { rootPaths = [ node.config.system.build.toplevel ]; };
      closureInfoBefore = pkgs.closureInfo { rootPaths = [ node-before.config.system.build.toplevel ]; };
    in
    {
      packages.x86_64-linux.default = pkgs.runCommand "compare"
        {
          inherit closureInfo closureInfoBefore;
          nativeBuildInputs = [ pkgs.nodePackages.insect ];
        } ''
        sizeBytes=$(cat $closureInfo/total-nar-size)
        sizeBeforeBytes=$(cat $closureInfoBefore/total-nar-size)
        insect "$((sizeBeforeBytes - sizeBytes)) bytes -> megabytes"
        touch $out
      '';
      packages.x86_64-linux.has-libX = closureInfoBefore;
      packages.x86_64-linux.no-libX = closureInfo;
    };
}
```

```
nix path-info -rsSh ".#packages.x86_64-linux.has-libX" --derivation | wc -l
2167
$ nix path-info -rsSh ".#packages.x86_64-linux.no-libX" --derivation | wc -l
1866
```
