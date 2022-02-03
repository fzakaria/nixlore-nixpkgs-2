From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Thu, 03 Feb 2022 07:15:30 +0000
Message-ID: <139075.c1028673194@nixpkgs.nixlore.dev>
In-Reply-To: <139075@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#issuecomment-1028673194
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have `ca-references` explicitly declared in my nix configuration, but still it's making it there somehow.

```
❯ fgrep ca- /etc/nix/nix.conf
extra-experimental-features = nix-command ca-references flakes
```

And my nix nixos configuration looks like:

```nix
{ inputs, pkgs, ...} : {
  nix = {

    gc = {
      automatic = true;
      dates = "13:37";
      options = "--delete-older-than 10d";
    };

    settings = {
      allowed-users = [ "@wheel" "root" ];
      sandbox = true;
      cores = 4;
      max-jobs = 1;
      substituters =  [
        "https://nix-community.cachix.org"
        "https://hydra.iohk.io"
        "https://nixpkgs-wayland.cachix.org"
      ];
      trusted-public-keys =  [
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "hydra.iohk.io:f/Ea+s+dFdN+3Y/G+FDgSq+a5NEWhJGzdjvKNGv0/EQ="
        "nixpkgs-wayland.cachix.org-1:3lwxaILxMRkVhehr5StQprHdEo4IrE8sRho9R9HOLYA="
      ];
    };

    checkConfig = false; # workaround for https://github.com/NixOS/nixpkgs/pull/139075#issuecomment-1027772745

    nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];

    package = pkgs.nix_2_6;

    extraOptions = ''
      experimental-features = nix-command flakes
      keep-outputs = true
      keep-derivations = true
    '';
  };
}
```
