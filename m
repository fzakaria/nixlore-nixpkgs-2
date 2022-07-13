From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `documentation.nixos.includeAllModules = true` causes infinite recursion
Date: Wed, 13 Jul 2022 08:13:17 +0000
Message-ID: <181009.c1182909602@nixpkgs.nixlore.dev>
In-Reply-To: <181009@nixpkgs.nixlore.dev>
References: <181009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181009#issuecomment-1182909602
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could temporarily reference its branch in your flake if you'd like to try it
I can confirm this fixes the recursion for me! :tada: 

Just changed the input in my system configuration and followed the `nixpkgs` input for the lollypops module:
```nix
    nixpkgs.url = "github:hercules-ci/nixpkgs/module-specialArgs";
    lollypops = {
      url = "github:pinpox/lollypops";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        utils.follows = "flake-utils";
      };
    };
```
I saw the PR is still a Draft, is there something preventing to merge this?
