From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Sun, 03 Sep 2023 02:23:16 +0000
Message-ID: <242098.c1703989388@nixpkgs.nixlore.dev>
In-Reply-To: <242098@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#issuecomment-1703989388
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I find some of the details of this a little confusing:

In particular, this:
```
    environment.sessionVariables = {
      NIX_PATH = cfg.nixPath;
    };

    nix.settings.nix-path = mkIf (! cfg.channel.enable) (mkDefault "");
```

is very weird, because it makes it so that there are now two variables for setting the nix path:

nix.settings.nix-path and nix.nixPath

and nix.settings.nix-path is not defaulted to the value of nix.nixPath

it also seems to me that nix.settings.nix-path

should be defined in nix.nix, not in nix-channel.nix, but yeah I'm finding all of this pretty confusing.

This is especially an issue in light of https://github.com/NixOS/nix/issues/8890 which is the same as https://github.com/NixOS/nix/issues/8890
