From: "Herschenglime" <Herschenglime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 14 Dec 2023 03:42:28 +0000
Message-ID: <216245.c1855078327@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1855078327
X-GitHub-Login: Herschenglime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I had some trouble figuring out how to set this up to test it out so I wanted to share what I did to get it working. 

I was able to follow [this comment](https://github.com/NixOS/nixpkgs/issues/76928#issuecomment-1578237227) by fufexan for the most part, but the path to howdy.nix has since changed since it became a folder instead of a file. The code in configuration.nix to get it set up is now as follows:

config.nix:
```nix
{ inputs, pkgs, ... }: {
  disabledModules = ["security/pam.nix"];
  imports = [
    "${inputs.nixpkgs-howdy}/nixos/modules/security/pam.nix"
    "${inputs.nixpkgs-howdy}/nixos/modules/services/security/howdy"
    "${inputs.nixpkgs-howdy}/nixos/modules/services/misc/linux-enable-ir-emitter.nix"
  ];
    
  services = {
    howdy = {
      enable = true;
      package = inputs.nixpkgs-howdy.legacyPackages.${pkgs.system}.howdy;
      settings = {
        video.device_path = "/dev/video2";
        # you may not need these
        core.no_confirmation = true;
        video.dark_threshold = 90;
      };
    };

    # in case your IR blaster does not blink, run `sudo linux-enable-ir-emitter configure`
    linux-enable-ir-emitter = {
      enable = true;
      package = inputs.nixpkgs-howdy.legacyPackages.${pkgs.system}.linux-enable-ir-emitter;
    };
  };
}
```

flake.nix input:
```nix
inputs = {
  # ...
    nixpkgs-howdy.url = "github:fufexan/nixpkgs/howdy";
    
  };
```

It works as expected, which is great!

However, I was wondering if you had any insight into how to potentially disable Howdy for GDM login only so that the keyring gets unlocked normally. Otherwise, upon reaching Gnome, I manually have to type in my password to unlock my keyring, and I also get a second ssh password prompt.

I'm pretty sure I edited the PAM configuration on Ubuntu in some way to prevent it from being run at login, but I'm not sure of the NixOS way to do it. Any advice would be greatly appreciated, thank you!
