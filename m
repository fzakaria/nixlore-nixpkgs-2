From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Fri, 15 Jan 2021 17:25:25 +0000
Message-ID: <109393.rc558454300@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc557812493@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc557812493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r558454300
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee.nix b/nixos/modules/services/networking/bee.nix
> @@ -0,0 +1,166 @@
> [...]
> +        defaultText = "pkgs.bee";
> +        example = "pkgs.bee-unstable";
> +        description = "The package providing the bee binary for the service.";
> +      };
> +
> +      ### NOTE let's call the nix variables the same as bee calls them
> +
> +      config = mkOption {

If you're looking to test this against your current system and assuming you have a local checkout of nixpkgs under `/home/attila-lendvai/nixpkgs` you could temporarily add something (very impure) like this to your `configuration.nix` and run `nixos-rebuild test`:
```
{ config, pkgs, ... }:
let
  master = import /home/attila-lendvai/nixpkgs {};
in
{
  imports = [
    /home/attila-lendvai/nixpkgs/nixos/modules/services/networking/bee.nix
  ];

  nixpkgs.overlays = [
    (self: super: {
      bee = (master.callPackage /home/attila-lendvai/nixpkgs/pkgs/applications/networking/bee.nix { }).bee;
    })
  ];

  services.bee.enable = true;
}
```

That probably isn't the best piece of advice I can give you, though. `build-vm` is your friend.
